require 'spec_helper'

RSpec.describe InsightJob, type: :job do
  let(:message) { FactoryBot.create(:incoming_message) }
  let(:client) { instance_double(InsightsService, call: { 'ok' => true }) }

  before { allow(InsightsService).to receive(:new).and_return(client) }

  it 'produces the insight for the message' do
    described_class.perform_now(message, :automatic_response_detection)
    expect(message.insights.sole).to have_attributes(
      kind: 'automatic_response_detection', output: { 'ok' => true }
    )
  end

  it 'discards the job when the service rejects the input' do
    allow(client).to receive(:call).
      and_raise(InsightsService::RejectedError.new('Bad', status: 422))
    expect {
      described_class.perform_now(message, :automatic_response_detection)
    }.not_to raise_error
  end
end
