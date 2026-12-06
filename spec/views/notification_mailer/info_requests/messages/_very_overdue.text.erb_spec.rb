require 'spec_helper'

RSpec.describe("notification_mailer/info_requests/messages/_very_overdue") do
  let!(:public_body) { FactoryBot.create(:public_body, name: "One & Two") }
  let!(:info_request) do
    FactoryBot.create(:overdue_request, public_body: public_body)
  end
  let!(:info_request_event) do
    FactoryBot.create(:overdue_event, info_request: info_request)
  end
  let!(:notification) do
    FactoryBot.create(:daily_notification,
                       info_request_event: info_request_event)
  end
  let(:template) do
    "notification_mailer/info_requests/messages/overdue"
  end

  before do
    allow(info_request).to receive(:legislation).and_return(
      FactoryBot.build(:legislation, short: "FOI & EIR")
    )
    render partial: template, locals: { info_request: info_request }
  end

  it "doesn't escape HTMLEntities in the public_body name" do
    expect(response).to include("One & Two")
    expect(response).not_to include("One &amp; Two")
  end

  it "doesn't escape HTMLEntities in the law used" do
    expect(response).to include("FOI & EIR")
    expect(response).not_to include("FOI &amp; EIR")
  end

  it "prints a link for the request" do
    target = respond_to_last_path(info_request)
    expected_url = signin_url(r: target)
    expect(response).to have_text(expected_url)
  end

  describe 'suggesting an internal review' do
    let(:very_overdue_template) do
      'notification_mailer/info_requests/messages/very_overdue'
    end

    it 'suggests an internal review' do
      response = render partial: very_overdue_template,
                        locals: { info_request: info_request }
      expect(response).to include('ask for an internal review')
    end

    context 'when the authority has no internal review' do
      it 'does not suggest an internal review' do
        public_body.add_tag_if_not_already_present('no_internal_review')
        response = render partial: very_overdue_template,
                          locals: { info_request: info_request }
        expect(response).to include('Click on the link below to tell them')
        expect(response).not_to include('internal review')
      end
    end
  end
end
