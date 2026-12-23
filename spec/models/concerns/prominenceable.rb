RSpec.shared_examples 'concerns/prominenceable' do |*factory_opts|
  let(:record) { FactoryBot.build(*factory_opts) }

  describe 'when validating' do
    it 'should be valid with valid prominence values' do
      %w[hidden requester_only normal].each do |prominence|
        record.prominence = prominence
        expect(record.valid?).to be true
      end
    end

    it 'should not be valid with an invalid prominence value' do
      record.prominence = 'invalid'
      expect(record.valid?).to be false
    end
  end
end
