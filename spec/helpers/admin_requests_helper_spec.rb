require 'spec_helper'

RSpec.describe AdminRequestsHelper do
  include AdminRequestsHelper

  describe '#hidden_user_explanation' do
    subject do
      hidden_user_explanation(label: label, message: message, state: state)
    end

    context 'with valid arguments' do
      let(:label) { 'A vexatious request' }
      let(:state) { 'vexatious' }
      let(:message) { 'vexatious' }

      it { is_expected.to match(/label class="radio inline"/) }
      it { is_expected.to match(/A vexatious request/) }
      it { is_expected.to match(/type="radio"/) }
      it { is_expected.to match(/name="reason"/) }
      it { is_expected.to match(/id="reason_vexatious_vexatious"/) }
      it { is_expected.to match(/value="vexatious"/) }
      it { is_expected.to match(/data-message="vexatious"/) }
    end

    context 'with an invalid state' do
      let(:label) { double }
      let(:state) { 'invalid' }
      let(:message) { double }

      it 'raises an ArgumentError' do
        expect { subject }.to raise_error(ArgumentError)
      end
    end
  end

  describe '#admin_described_states' do
    let(:info_request) { FactoryBot.build(:info_request) }

    it 'leaves out the admin only states' do
      expect(helper.admin_described_states(info_request)).
        not_to include('vexatious', 'not_foi')
    end

    it 'keeps the current state when it is an admin only state' do
      info_request.described_state = 'vexatious'
      states = helper.admin_described_states(info_request)
      expect(states).to include('vexatious')
      expect(states).not_to include('not_foi')
    end
  end
end
