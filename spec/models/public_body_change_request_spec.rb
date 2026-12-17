# == Schema Information
#
# Table name: public_body_change_requests
#
#  id                :integer          not null, primary key
#  user_email        :string
#  user_name         :string
#  user_id           :integer
#  public_body_name  :text
#  public_body_id    :integer
#  public_body_email :string
#  source_url        :text
#  notes             :text
#  is_open           :boolean          default(TRUE), not null
#  created_at        :datetime         not null
#  updated_at        :datetime         not null
#

require 'spec_helper'

RSpec.describe PublicBodyChangeRequest do
  describe '.closed' do
    subject { described_class.closed }

    let!(:open_request) do
      FactoryBot.create(:body_update, :open)
    end

    let!(:closed_request) do
      FactoryBot.create(:body_update, is_open: false)
    end

    it { is_expected.to include(closed_request) }
    it { is_expected.not_to include(open_request) }
  end

  describe '#current_public_body_email' do
    subject { change_request.current_public_body_email }

    context 'when adding a public body' do
      let(:change_request) { FactoryBot.build(:body_addition) }
      it { is_expected.to be_nil }
    end

    context 'when updating a public body' do
      let(:change_request) do
        body = FactoryBot.build(:public_body, request_email: 'prev@localhost')
        FactoryBot.create(:body_update,
                          public_body: body,
                          public_body_email: 'new@localhost')
      end

      it { is_expected.to eq('prev@localhost') }
    end
  end

  describe '#public_body_email_unchanged?' do
    subject { change_request.public_body_email_unchanged? }

    let(:body) do
      FactoryBot.build(:public_body, request_email: 'prev@localhost')
    end

    context 'when adding a public body without an email' do
      let(:change_request) do
        FactoryBot.build(:body_addition, public_body_email: nil)
      end

      it { is_expected.to eq(false) }
    end

    context 'when the proposed email differs from the current one' do
      let(:change_request) do
        FactoryBot.build(:body_update,
                         public_body: body,
                         public_body_email: 'new@localhost')
      end

      it { is_expected.to eq(false) }
    end

    context 'when the proposed email is the same as the current one' do
      let(:change_request) do
        FactoryBot.build(:body_update,
                         public_body: body,
                         public_body_email: 'prev@localhost')
      end

      it { is_expected.to eq(true) }
    end
  end

  describe '#admin_notification' do
    subject(:mail) { change_request.admin_notification }

    context 'when adding a public body' do
      let(:change_request) { FactoryBot.create(:body_addition) }

      it 'returns the add authority mail' do
        expect(mail.subject).to match(/Add authority/)
      end
    end

    context 'when updating a public body' do
      let(:change_request) { FactoryBot.create(:body_update) }

      it 'returns the update email address mail' do
        expect(mail.subject).to match(/Update email address/)
      end
    end
  end

  describe '#user_response' do
    subject(:mail) { change_request.user_response('Thanks', "  Done  \n") }

    let(:change_request) do
      FactoryBot.create(:body_addition, user: nil,
                                        user_name: 'Jane Doe',
                                        user_email: 'jane@example.com')
    end

    it 'addresses the mail to the requester' do
      expect(mail.to).to eq(['jane@example.com'])
    end

    it 'uses the given subject' do
      expect(mail.subject).to eq('Thanks')
    end

    it 'uses the stripped message as the body' do
      expect(mail.body.to_s).to eq("Done\n")
    end
  end
end

RSpec.describe PublicBodyChangeRequest, 'when validating' do
  it 'should not be valid without a public body name' do
    change_request = PublicBodyChangeRequest.new
    expect(change_request.valid?).to be false
    expect(change_request.errors[:public_body_name]).to eq(['Please enter the name of the authority'])
  end

  it 'should not be valid without a user name if there is no user' do
    change_request = PublicBodyChangeRequest.new(public_body_name: 'New Body')
    expect(change_request.valid?).to be false
    expect(change_request.errors[:user_name]).to eq(['Please enter your name'])
  end

  it 'should not be valid without a user email address if there is no user' do
    change_request = PublicBodyChangeRequest.new(public_body_name: 'New Body')
    expect(change_request.valid?).to be false
    expect(change_request.errors[:user_email]).to eq(['Please enter your email address'])
  end

  it 'should be valid with a user and no name or email address' do
    user = FactoryBot.build(:user)
    change_request = PublicBodyChangeRequest.new(user: user,
                                                 public_body_name: 'New Body')
    expect(change_request.valid?).to be true
  end

  it 'should validate the format of a user email address entered' do
    change_request = PublicBodyChangeRequest.new(public_body_name: 'New Body',
                                                 user_email: '@example.com')
    expect(change_request.valid?).to be false
    expect(change_request.errors[:user_email]).to eq(["Your email doesn't look like a valid address"])
  end

  it 'should validate the format of a public body email address entered' do
    change_request = PublicBodyChangeRequest.new(public_body_name: 'New Body',
                                                 public_body_email: '@example.com')
    expect(change_request.valid?).to be false
    expect(change_request.errors[:public_body_email]).to eq(["The authority email doesn't look like a valid address"])
  end
end

RSpec.describe PublicBodyChangeRequest, 'get_user_name' do
  it 'should return the user_name field if there is no user association' do
    change_request = PublicBodyChangeRequest.new(user_name: 'Test User')
    expect(change_request.get_user_name).to eq('Test User')
  end

  it 'should return the name of the associated user if there is one' do
    user = FactoryBot.build(:user)
    change_request = PublicBodyChangeRequest.new(user: user)
    expect(change_request.get_user_name).to eq(user.name)
  end
end

RSpec.describe PublicBodyChangeRequest, 'get_user_email' do
  it 'should return the user_email field if there is no user association' do
    change_request = PublicBodyChangeRequest.new(user_email: 'user@example.com')
    expect(change_request.get_user_email).to eq('user@example.com')
  end

  it 'should return the email of the associated user if there is one' do
    user = FactoryBot.build(:user)
    change_request = PublicBodyChangeRequest.new(user: user)
    expect(change_request.get_user_email).to eq(user.email)
  end
end

RSpec.describe PublicBodyChangeRequest, '.additions' do
  let!(:addition) { FactoryBot.create(:body_addition) }
  let!(:update) { FactoryBot.create(:body_update) }

  it "returns requests where the public_body_id is nil" do
    expect(PublicBodyChangeRequest.additions).to eq([addition])
  end
end

RSpec.describe PublicBodyChangeRequest, '.updates' do
  let!(:addition) { FactoryBot.create(:body_addition) }
  let!(:update) { FactoryBot.create(:body_update) }

  it "returns requests where the public_body_id is not nil" do
    expect(PublicBodyChangeRequest.updates).to eq([update])
  end
end

RSpec.describe PublicBodyChangeRequest, '.open' do
  let(:open_request) do
    FactoryBot.create(:body_update, :open)
  end

  let(:closed_request) do
    FactoryBot.create(:body_update, is_open: false)
  end

  it "returns requests where the is_open is true" do
    expect(PublicBodyChangeRequest.open).to eq([open_request])
  end
end

RSpec.describe PublicBodyChangeRequest, 'get_public_body_name' do
  it 'should return the public_body_name field if there is no public body association' do
    change_request = PublicBodyChangeRequest.new(public_body_name: 'Test Authority')
    expect(change_request.get_public_body_name).to eq('Test Authority')
  end

  it 'should return the name of the associated public body if there is one' do
    public_body = FactoryBot.build(:public_body)
    change_request = PublicBodyChangeRequest.new(public_body: public_body)
    expect(change_request.get_public_body_name).to eq(public_body.name)
  end
end

RSpec.describe PublicBodyChangeRequest, 'when creating a comment for the associated public body' do
  it 'should include requesting user, source_url and notes' do
    change_request = PublicBodyChangeRequest.new(user_name: 'Test User',
                                                 user_email: 'test@example.com',
                                                 source_url: 'http://www.example.com',
                                                 notes: 'Some notes')
    expected = "Requested by: Test User (test@example.com)\nSource URL: http://www.example.com\nNotes: Some notes"
    expect(change_request.comment_for_public_body).to eq(expected)
  end
end

RSpec.describe PublicBodyChangeRequest, '#request_subject' do
  context 'requesting a new authority' do
    it 'returns an appropriate subject line' do
      change_request = PublicBodyChangeRequest.new(public_body_name: 'Test')
      expect(change_request.request_subject).
        to eq('Add authority - Test')
    end

    it 'does not HTML escape the authority name' do
      change_request =
        PublicBodyChangeRequest.new(public_body_name: "Test's")
      expect(change_request.request_subject).
        to eq('Add authority - Test\'s')
    end

    it 'does not mark subject line with unescaped text as html_safe' do
      change_request =
        PublicBodyChangeRequest.new(public_body_name: "Test's")
      expect(change_request.request_subject.html_safe?).to eq(false)
    end
  end

  context 'updating an existing authority' do
    it 'returns an appropriate subject line' do
      public_body = FactoryBot.build(:public_body)
      change_request = PublicBodyChangeRequest.new(public_body: public_body)
      expect(change_request.request_subject).
        to eq("Update email address - #{public_body.name}")
    end

    it 'does not HTML escape the authority name' do
      public_body = FactoryBot.build(:public_body, name: "Test's")
      change_request = PublicBodyChangeRequest.new(public_body: public_body)
      expect(change_request.request_subject).
        to eq('Update email address - Test\'s')
    end
  end
end

RSpec.describe PublicBodyChangeRequest, '#addition?' do
  it 'returns false if there is an associated public_body' do
    public_body = FactoryBot.build(:public_body)
    change_request = PublicBodyChangeRequest.new(public_body: public_body)
    expect(change_request.addition?).to eq(false)
  end

  it 'returns true if there is no associated public_body' do
    change_request = PublicBodyChangeRequest.new(public_body_name: 'Test')
    expect(change_request.addition?).to eq(true)
  end
end

RSpec.describe PublicBodyChangeRequest, '#open?' do
  it 'returns true if the change request is open' do
    change_request = PublicBodyChangeRequest.new(is_open: true)
    expect(change_request.open?).to eq(true)
  end

  it 'returns false if the change request is closed' do
    change_request = PublicBodyChangeRequest.new(is_open: false)
    expect(change_request.open?).to eq(false)
  end
end

RSpec.describe PublicBodyChangeRequest, 'when creating a default subject for a response email' do
  it 'should create an appropriate subject for a request to add a body' do
    change_request = PublicBodyChangeRequest.new(public_body_name: 'Test Body')
    expect(change_request.default_response_subject).
      to eq('Re: Add authority - Test Body')
  end

  it 'should create an appropriate subject for a request to update an email address' do
    public_body = FactoryBot.build(:public_body)
    change_request = PublicBodyChangeRequest.new(public_body: public_body)
    expect(change_request.default_response_subject).
      to eq("Re: Update email address - #{public_body.name}")
  end
end
