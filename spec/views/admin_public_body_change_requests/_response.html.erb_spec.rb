require 'spec_helper'

RSpec.describe 'admin_public_body_change_requests/_response' do
  before do
    assign :change_request, change_request
    render partial: 'admin_public_body_change_requests/response'
  end

  context 'when adding a public body' do
    let(:change_request) do
      FactoryBot.create(:body_addition, public_body_name: "Test's")
    end

    it 'defaults the subject to a reply to the admin notification' do
      expect(rendered).to have_field(
        'subject', with: "Re: Add authority - Test's"
      )
    end
  end

  context 'when updating a public body' do
    let(:change_request) do
      FactoryBot.create(
        :body_update,
        public_body: FactoryBot.create(:public_body, name: "Test's")
      )
    end

    it 'defaults the subject to a reply to the admin notification' do
      expect(rendered).to have_field(
        'subject', with: "Re: Update email address - Test's"
      )
    end
  end
end
