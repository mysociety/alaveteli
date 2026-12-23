require 'models/concerns/prominenceable'

RSpec.shared_examples 'concerns/prominenceable/inherited' do |*factory_opts|
  it_behaves_like 'concerns/prominenceable', *factory_opts

  let(:record) { FactoryBot.build(*factory_opts) }

  it 'is not valid with the request-only prominence "backpage"' do
    record.prominence = 'backpage'
    expect(record).not_to be_valid
  end

  describe 'when asked if it is indexed by search' do
    subject { record.indexed_by_search? }

    it 'should return false if it has prominence "hidden"' do
      record.prominence = 'hidden'
      is_expected.to be false
    end

    it 'should return false if it has prominence "requester_only"' do
      record.prominence = 'requester_only'
      is_expected.to be false
    end

    it 'should return true if it has prominence "normal"' do
      record.prominence = 'normal'
      is_expected.to be true
    end
  end

  describe '#visibility' do
    subject { record.visibility.public? }

    it { is_expected.to be true }

    it 'is not public when the record is not public' do
      record.prominence = 'requester_only'
      is_expected.to be false
    end

    it 'is not public when the record it belongs to is not public' do
      parent.prominence = 'hidden'
      is_expected.to be false
    end
  end
end
