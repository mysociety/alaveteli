# == Schema Information
#
# Table name: insights
#
#  id              :bigint           not null, primary key
#  info_request_id :bigint
#  subject_type    :string           not null
#  subject_id      :bigint           not null
#  kind            :string           not null
#  input_digest    :string           not null
#  output          :jsonb
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#
require 'spec_helper'

RSpec.describe Insight, type: :model do
  describe 'validations' do
    it 'requires a known kind' do
      insight = FactoryBot.build(:insight, kind: 'other')
      expect(insight).not_to be_valid
    end

    it 'allows one insight for each subject and kind' do
      insight = FactoryBot.create(:insight)
      duplicate = FactoryBot.build(
        :insight, subject: insight.subject, info_request: insight.info_request
      )
      expect(duplicate).not_to be_valid
    end

    it 'requires an input digest' do
      insight = FactoryBot.build(:insight, input_digest: nil)
      expect(insight).not_to be_valid
    end
  end

  describe '#produce' do
    let(:message) { FactoryBot.create(:incoming_message) }
    let(:insight) do
      Insight.new(subject: message, kind: :automatic_response_detection)
    end

    let(:client) { instance_double(InsightsService) }
    let(:output) do
      JSON.parse(file_fixture(
        'insights_service/automatic_response_detection.json'
      ).read)
    end

    before do
      allow(InsightsService).to receive(:new).and_return(client)
      allow(client).to receive(:call).and_return(output)
      allow(message).to receive(:get_main_body_text_folded).
        and_return('Out of office')
    end

    it 'sends the redacted main body to the service' do
      insight.produce
      expect(client).to have_received(:call).
        with('automatic_response_detection', body: 'Out of office', fast: false)
    end

    it 'saves the output for the request' do
      insight.produce
      expect(insight.reload).to have_attributes(
        info_request: message.info_request, output: output
      )
    end

    it 'does not call the service again for the same input' do
      insight.produce
      insight.produce
      expect(client).to have_received(:call).once
    end

    it 'calls the service again when the input changes' do
      insight.produce
      allow(message).to receive(:get_main_body_text_folded).
        and_return('[REDACTED]')
      insight.produce
      expect(client).to have_received(:call).twice
    end

    it 'cuts the body to the length the service allows' do
      allow(message).to receive(:get_main_body_text_folded).
        and_return('a' * 100_001)
      insight.produce
      expect(client).to have_received(:call).
        with(anything, hash_including(body: 'a' * 100_000))
    end

    it 'skips a message with no body text' do
      allow(message).to receive(:get_main_body_text_folded).and_return('')
      insight.produce
      expect(client).not_to have_received(:call)
    end

    it 'skips a hidden main body' do
      message.get_main_body_text_part.update!(prominence: 'hidden')
      insight.produce
      expect(client).not_to have_received(:call)
    end

    it 'skips a hidden message' do
      message.update!(prominence: 'hidden')
      insight.produce
      expect(client).not_to have_received(:call)
    end

    it 'skips a hidden request' do
      message.info_request.update!(prominence: 'hidden')
      insight.produce
      expect(client).not_to have_received(:call)
    end

    it 'skips an embargoed request' do
      FactoryBot.create(:embargo, info_request: message.info_request)
      message.info_request.reload
      insight.produce
      expect(client).not_to have_received(:call)
    end

    it 'saves nothing when the service fails' do
      allow(client).to receive(:call).
        and_raise(InsightsService::Error.new('Down', status: 503))
      expect { insight.produce }.to raise_error(InsightsService::Error)
      expect(insight).not_to be_persisted
    end
  end
end
