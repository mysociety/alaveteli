require 'spec_helper'

RSpec.describe "notification_mailer/very_overdue_notification" do
  let(:body) { FactoryBot.create(:public_body, name: "Apostrophe's") }
  let(:request) do
    FactoryBot.create(:info_request,
                      public_body: body,
                      title: "Request apostrophe's data")
  end

  before do
    allow(AlaveteliConfiguration).to receive(:site_name).
      and_return("l'Information")
  end

  it "does not add HTMLEntities to the FOI law title" do
    allow(request).to receive(:legislation).and_return(
      FactoryBot.build(:legislation, short: "Test's Law")
    )
    assign(:info_request, request)
    render
    expect(response).to match("your Test's Law request")
  end

  it "does not add HTMLEntities to the request title" do
    assign(:info_request, request)
    render
    expect(response).to match("your FOI request Request apostrophe's data")
  end

  it "does not add HTMLEntities to the public body name" do
    assign(:info_request, request)
    render
    expect(response).to match("Apostrophe's are long overdue")
    expect(response).to match("send a message to Apostrophe's")
  end

  it "does not add HTMLEntities to the site name" do
    assign(:info_request, request)
    render
    expect(response).to match("the l'Information team")
  end

  it 'suggests an internal review' do
    assign(:info_request, request)
    render
    expect(response).to match('ask for an internal review')
  end

  context 'when the authority has no internal review' do
    it 'does not suggest an internal review' do
      body.add_tag_if_not_already_present('no_internal_review')
      assign(:info_request, request)
      render
      expect(response).to match('telling them to reply to your request.')
      expect(response).not_to match('internal review')
    end
  end
end
