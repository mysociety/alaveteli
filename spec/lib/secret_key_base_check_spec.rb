require 'spec_helper'

RSpec.describe SecretKeyBaseCheck do
  describe '.verify!' do
    subject(:verify) { described_class.verify!(secret) }

    context 'with a random secret' do
      let(:secret) { SecureRandom.hex(64) }

      it 'does not raise' do
        expect { verify }.not_to raise_error
      end
    end

    described_class::PUBLIC_VALUES.each do |value|
      context "with the public value #{value.truncate(20)}" do
        let(:secret) { value }

        it 'raises' do
          expect { verify }.
            to raise_error(described_class::InsecureSecretError)
        end
      end
    end

    context 'with a short secret' do
      let(:secret) { SecureRandom.hex(31) }

      it 'raises' do
        expect { verify }.to raise_error(described_class::InsecureSecretError)
      end
    end

    context 'with a blank secret' do
      let(:secret) { nil }

      it 'raises' do
        expect { verify }.to raise_error(described_class::InsecureSecretError)
      end
    end
  end

  describe '.secure_or_generate' do
    it 'returns a secure secret' do
      secret = SecureRandom.hex(64)
      expect(described_class.secure_or_generate(secret)).to eq(secret)
    end

    it 'generates a new secret for a public value' do
      secret = described_class::PUBLIC_VALUES.first
      generated = described_class.secure_or_generate(secret)
      expect(described_class.new(generated)).to be_secure
    end

    it 'generates a new secret for a blank value' do
      generated = described_class.secure_or_generate('')
      expect(described_class.new(generated)).to be_secure
    end
  end
end
