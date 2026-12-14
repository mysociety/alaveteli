require 'spec_helper'

RSpec.describe InsightsService do
  let(:client) { described_class.new(url: 'http://llm.test/', token: 'abc') }
  let(:endpoint) { 'http://llm.test/endpoint/foi/automatic_response_detection' }

  describe '#call' do
    it 'posts the payload as JSON with the token' do
      stub = stub_request(:post, endpoint).
        with(
          body: { body: 'Out of office', fast: false }.to_json,
          headers: {
            'Authorization' => 'Bearer abc',
            'Content-Type' => 'application/json'
          }
        ).
        to_return(body: '{"is_automatic":true}')

      client.call(:automatic_response_detection,
                  body: 'Out of office', fast: false)

      expect(stub).to have_been_requested
    end

    it 'returns the parsed response' do
      stub_request(:post, endpoint).to_return(body: '{"is_automatic":true}')
      expect(client.call(:automatic_response_detection, body: 'Hi')).
        to eq('is_automatic' => true)
    end

    it 'sends no Authorization header without a token' do
      client = described_class.new(url: 'http://llm.test', token: nil)
      stub = stub_request(:post, endpoint).
        with { |request| !request.headers.key?('Authorization') }.
        to_return(body: '{}')

      client.call(:automatic_response_detection, body: 'Hi')

      expect(stub).to have_been_requested
    end

    it 'raises an error with the status when the service fails' do
      stub_request(:post, endpoint).
        to_return(status: 503, body: '{"detail":"Unavailable"}')

      expect { client.call(:automatic_response_detection, body: 'Hi') }.
        to raise_error(an_instance_of(InsightsService::Error).
          and(having_attributes(status: 503)),
          'Insights service automatic_response_detection returned 503')
    end

    it 'raises a rejected error when the service refuses the input' do
      stub_request(:post, endpoint).
        to_return(status: 422, body: '{"detail":"Secret text"}')

      expect { client.call(:automatic_response_detection, body: 'Hi') }.
        to raise_error(InsightsService::RejectedError) { |error|
          expect(error.message).not_to include('Secret text')
        }
    end

    it 'raises a retryable error when the service is busy' do
      stub_request(:post, endpoint).to_return(status: 429)

      expect { client.call(:automatic_response_detection, body: 'Hi') }.
        to raise_error(an_instance_of(InsightsService::Error))
    end
  end
end
