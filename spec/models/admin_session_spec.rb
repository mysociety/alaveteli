require 'spec_helper'

RSpec.describe AdminSession do
  subject(:admin_session) { described_class.new(session) }

  let(:user) { FactoryBot.create(:admin_user) }

  let(:session) do
    {
      user_id: user.id,
      user_login_token: user.login_token
    }
  end

  shared_context 'when admins must use two factor auth' do
    before do
      allow(AlaveteliConfiguration).
        to receive(:enable_two_factor_auth).and_return(true)
      AdminController.require_two_factor_auth = true
    end

    after do
      AdminController.require_two_factor_auth = false
    end
  end

  describe '#admin?' do
    it 'is true for an admin' do
      expect(admin_session).to be_admin
    end

    it 'is false without a signed in user' do
      session.delete(:user_id)
      expect(admin_session).not_to be_admin
    end

    it 'is false for a user who is not an admin' do
      user.remove_role(:admin)
      expect(admin_session).not_to be_admin
    end

    context 'with a banned admin' do
      let(:user) { FactoryBot.create(:admin_user, :banned) }

      it 'is false' do
        expect(admin_session).not_to be_admin
      end
    end

    context 'when admins must use two factor auth' do
      include_context 'when admins must use two factor auth'

      it 'is true for an admin without two factor auth' do
        expect(admin_session).to be_admin
      end
    end
  end

  describe '#valid?' do
    it 'is true for an admin' do
      expect(admin_session).to be_valid
    end

    it 'is false for a user who is not an admin' do
      user.remove_role(:admin)
      expect(admin_session).not_to be_valid
    end

    context 'when admins must use two factor auth' do
      include_context 'when admins must use two factor auth'

      it 'is false for an admin without two factor auth' do
        expect(admin_session).not_to be_valid
      end

      it 'is true when the site has two factor auth off' do
        allow(AlaveteliConfiguration).
          to receive(:enable_two_factor_auth).and_return(false)
        expect(admin_session).to be_valid
      end

      context 'with two factor auth' do
        let(:user) { FactoryBot.create(:admin_user, :enable_totp) }

        it 'is true for an admin' do
          expect(admin_session).to be_valid
        end
      end
    end
  end
end
