require 'spec_helper'

RSpec.describe InfoRequest::Export::Csv do
  describe '#contents' do
    let(:request) do
      FactoryBot.create(
        :info_request, created_at: Time.zone.parse('2019-11-04 10:30:00')
      )
    end

    let(:info_requests) { InfoRequest.where(id: request.id) }

    subject(:contents) { described_class.new(info_requests).contents }

    it 'generates info request contents' do
      is_expected.to match_array(
        [
          { request_url: 'http://test.host/request/' + request.url_title,
            authority_name: request.public_body.name,
            number_of_replies: 0,
            request_status: 'Awaiting response',
            request_title: request.title,
            request_submitted_at: '2019-11-04 10:30:00' }
        ]
      )
    end

    context 'when the info request has responses' do
      before do
        FactoryBot.create(:incoming_message, info_request: request)
      end

      it 'counts the replies' do
        expect(contents.first[:number_of_replies]).to eq 1
      end
    end

    context 'when the info request has the status updated' do
      before do
        request.set_described_state('waiting_clarification')
      end

      it 'uses the updated status' do
        expect(contents.first[:request_status]).to eq 'Awaiting clarification'
      end
    end
  end

  describe '#to_csv' do
    let(:instance) { described_class.new(InfoRequest.none) }
    subject { instance.to_csv }

    it 'returns CSV string from contents' do
      allow(instance).to receive(:contents).and_return(
        [{ foo: 'Foo', bar: 'Bar' }]
      )

      is_expected.to eq <<~CSV
        foo,bar
        Foo,Bar
      CSV
    end

    context 'without any info requests' do
      it { is_expected.to eq '' }
    end
  end
end
