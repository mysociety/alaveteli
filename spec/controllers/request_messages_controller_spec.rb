require 'spec_helper'

RSpec.describe RequestMessagesController do
  let(:info_request) { FactoryBot.create(:info_request) }
  let(:json) { JSON.parse(response.body) }

  before do
    allow(AlaveteliConfiguration).
      to receive(:enable_message_json).and_return(true)
  end

  def get_message(action, message)
    get action, params: {
      request_url_title: message.info_request.url_title,
      id: message.id,
      format: 'json'
    }
  end

  shared_examples 'a public message' do |action|
    it 'returns the message' do
      get_message(action, message)
      expect(response).to have_http_status(:ok)
      expect(json['id']).to eq(message.id)
    end

    it 'can be cached when signed out' do
      get_message(action, message)
      expect(response.headers['Cache-Control']).to eq('max-age=3600, public')
      expect(response.headers['Set-Cookie']).to be_nil
    end

    it 'asks search engines not to index it' do
      get_message(action, message)
      expect(response.headers['X-Robots-Tag']).to eq('noindex, nofollow')
    end

    it 'returns the message when the request is backpaged' do
      info_request.update!(prominence: 'backpage')
      get_message(action, message)
      expect(response).to have_http_status(:ok)
    end

    it 'does not find the message through another request' do
      other_request = FactoryBot.create(:info_request)

      expect {
        get action, params: { request_url_title: other_request.url_title,
                              id: message.id, format: 'json' }
      }.to raise_error(ActiveRecord::RecordNotFound)
    end

    %w[hidden requester_only].each do |prominence|
      it "is forbidden when the message is #{prominence}" do
        message.update!(prominence: prominence)
        get_message(action, message)
        expect(response).to have_http_status(:forbidden)
        expect(response.body).to be_empty
      end

      it "is forbidden when the request is #{prominence}" do
        info_request.update!(prominence: prominence)
        get_message(action, message)
        expect(response).to have_http_status(:forbidden)
        expect(response.body).to be_empty
      end
    end

    it 'is forbidden to the requester when the message is requester_only' do
      message.update!(prominence: 'requester_only')
      sign_in info_request.user
      get_message(action, message)
      expect(response).to have_http_status(:forbidden)
    end

    it 'is forbidden when the message is erased' do
      message.update_columns(erased_at: Time.zone.now)
      get_message(action, message)
      expect(response).to have_http_status(:forbidden)
      expect(response.body).to be_empty
    end

    it 'is not found when message JSON is turned off' do
      allow(AlaveteliConfiguration).
        to receive(:enable_message_json).and_return(false)

      expect { get_message(action, message) }.
        to raise_error(ActiveRecord::RecordNotFound)
    end

    it 'is not found when the request is embargoed' do
      FactoryBot.create(:embargo, info_request: info_request)

      expect { get_message(action, message) }.
        to raise_error(ActiveRecord::RecordNotFound)
    end
  end

  describe 'GET incoming' do
    let(:message) do
      FactoryBot.create(:incoming_message, info_request: info_request)
    end

    include_examples 'a public message', :incoming
  end

  describe 'GET outgoing' do
    let(:message) { info_request.outgoing_messages.first }

    include_examples 'a public message', :outgoing
  end

  describe 'routing' do
    it 'only serves JSON' do
      expect(get: '/request/a/incoming/1.json').to route_to(
        controller: 'request_messages', action: 'incoming',
        request_url_title: 'a', id: '1', format: 'json'
      )
      expect(get: '/request/a/outgoing/1.json').to be_routable
      expect(get: '/request/a/incoming/1').to route_to(
        controller: 'general', action: 'not_found',
        path: 'request/a/incoming/1'
      )
    end
  end
end
