require 'spec_helper'

RSpec.describe InfoRequest::Prominence::Calculator do
  let(:info_request) { FactoryBot.build(:info_request) }
  let(:embargoed_request) { FactoryBot.create(:embargoed_request) }

  def expect_value(prominence, method, value)
    info_request.prominence = prominence
    expect(described_class.new(info_request).send(method)).to eq(value)
  end

  def expect_embargoed_value(prominence, method, value)
    embargoed_request.prominence = prominence
    expect(described_class.new(embargoed_request).send(method)).to eq(value)
  end

  describe '#public?' do
    it 'returns true if its prominence is normal' do
      expect_value('normal', :public?, true)
    end

    it 'returns true if its prominence is backpage' do
      expect_value('backpage', :public?, true)
    end

    it 'returns false if its prominence is hidden' do
      expect_value('hidden', :public?, false)
    end

    it 'returns false if its prominence is requester_only' do
      expect_value('requester_only', :public?, false)
    end

    context 'when there is an embargo' do
      it 'returns false if its prominence is normal' do
        expect_embargoed_value('normal', :public?, false)
      end

      it 'returns false if its prominence is backpage' do
        expect_embargoed_value('backpage', :public?, false)
      end

      it 'returns false if its prominence is hidden' do
        expect_embargoed_value('hidden', :public?, false)
      end

      it 'returns false if its prominence is requester_only' do
        expect_embargoed_value('requester_only', :public?, false)
      end
    end
  end

  describe '#is_searchable?' do
    it 'returns true if its prominence is normal' do
      expect_value('normal', :is_searchable?, true)
    end

    it 'returns false if its prominence is backpage' do
      expect_value('backpage', :is_searchable?, false)
    end

    it 'returns false if its prominence is hidden' do
      expect_value('hidden', :is_searchable?, false)
    end

    it 'returns false if its prominence is requester_only' do
      expect_value('requester_only', :is_searchable?, false)
    end

    context 'when there is an embargo' do
      it 'returns false if its prominence is normal' do
        expect_embargoed_value('normal', :is_searchable?, false)
      end

      it 'returns false if its prominence is backpage' do
        expect_embargoed_value('backpage', :is_searchable?, false)
      end

      it 'returns false if its prominence is hidden' do
        expect_embargoed_value('hidden', :is_searchable?, false)
      end

      it 'returns false if its prominence is requester_only' do
        expect_embargoed_value('requester_only', :is_searchable?, false)
      end
    end
  end

  describe '#private?' do
    it 'returns false if its prominence is normal' do
      expect_value('normal', :private?, false)
    end

    it 'returns false if its prominence is backpage' do
      expect_value('backpage', :private?, false)
    end

    it 'returns true if its prominence is hidden' do
      expect_value('hidden', :private?, true)
    end

    it 'returns true if its prominence is requester_only' do
      expect_value('requester_only', :private?, true)
    end

    context 'when there is an embargo' do
      it 'returns true if its prominence is normal' do
        expect_embargoed_value('normal', :private?, true)
      end

      it 'returns true if its prominence is backpage' do
        expect_embargoed_value('backpage', :private?, true)
      end

      it 'returns true if its prominence is hidden' do
        expect_embargoed_value('hidden', :private?, true)
      end

      it 'returns true if its prominence is requester_only' do
        expect_embargoed_value('requester_only', :private?, true)
      end
    end
  end

  describe '#requester_only?' do
    it 'returns false if its prominence is normal' do
      expect_value('normal', :requester_only?, false)
    end

    it 'returns false if its prominence is backpage' do
      expect_value('backpage', :requester_only?, false)
    end

    it 'returns false if its prominence is hidden' do
      expect_value('hidden', :requester_only?, false)
    end

    it 'returns true if its prominence is requester_only' do
      expect_value('requester_only', :requester_only?, true)
    end
  end

  describe '#hidden?' do
    it 'returns false if its prominence is normal' do
      expect_value('normal', :hidden?, false)
    end

    it 'returns false if its prominence is backpage' do
      expect_value('backpage', :hidden?, false)
    end

    it 'returns true if its prominence is hidden' do
      expect_value('hidden', :hidden?, true)
    end

    it 'returns false if its prominence is requester_only' do
      expect_value('requester_only', :hidden?, false)
    end
  end

  describe '#to_s' do
    it 'returns the prominence of the request' do
      expect_value('normal', :to_s, 'normal')
    end
  end

  it 'keeps the is_ names as aliases' do
    calculator = described_class.new(info_request)
    expect(calculator.method(:is_public?)).to eq(calculator.method(:public?))
  end
end
