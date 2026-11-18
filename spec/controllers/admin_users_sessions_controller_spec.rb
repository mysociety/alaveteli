require 'spec_helper'

RSpec.describe AdminUsersSessionsController do
  let(:admin_user) { FactoryBot.create(:admin_user) }
  let(:target_user) { FactoryBot.create(:user) }

  describe 'POST #create' do
    before do
      sign_in admin_user
    end

    it 'remembers the current admin' do
      post :create, params: { id: target_user.id }
      expect(session[:admin_id]).to eq(admin_user.id)
    end

    it 'remembers the current admin login token' do
      post :create, params: { id: target_user.id }
      expect(session[:admin_login_token]).to eq(admin_user.login_token)
    end

    it 'logs in as another user' do
      post :create, params: { id: target_user.id }
      expect(session[:user_id]).to eq(target_user.id)
    end

    it 'sets the login token to ' do
      post :create, params: { id: target_user.id }
      expect(session[:user_login_token]).to eq(target_user.login_token)
    end

    it 'sets the user_circumstance session to login_as' do
      post :create, params: { id: target_user.id }
      expect(session[:user_circumstance]).to eq('login_as')
    end

    it 'redirects to the target user page' do
      post :create, params: { id: target_user.id }
      expect(response).to redirect_to(user_path(target_user))
    end

    it 'loads target user when next authenticating' do
      post :create, params: { id: target_user.id }
      expect(controller.send(:authenticated_user)).to eq(admin_user)
      # reset user so authenticated_user reloads
      controller.instance_variable_set(:@user, nil)
      expect(controller.send(:authenticated_user)).to eq(target_user)
    end

    context 'with an unconfirmed user' do
      let(:target_user) { FactoryBot.create(:unconfirmed_user) }

      it 'confirms their account' do
        post :create, params: { id: target_user.id }
        expect(target_user.reload.email_confirmed).to eq(true)
      end
    end

    context 'if the user cannot log in as the user' do
      let(:target_user) { FactoryBot.create(:pro_user) }

      it 'redirects to the admin user page for that user' do
        with_feature_enabled(:alaveteli_pro) do
          post :create, params: { id: target_user.id }
          expect(response).to redirect_to(admin_user_path(target_user))
        end
      end

      it 'shows an error message' do
        with_feature_enabled(:alaveteli_pro) do
          post :create, params: { id: target_user.id }
          expect(flash[:error]).
            to eq "You don't have permission to log in as #{ target_user.name }"
        end
      end
    end
  end

  describe 'DELETE #destroy' do
    let(:login_as_session) do
      {
        admin_id: admin_user.id,
        admin_login_token: admin_user.login_token,
        user_circumstance: 'login_as'
      }
    end

    before do
      allow(controller).to receive(:authenticate).and_call_original
      sign_in target_user
    end

    it 'clears the current admin' do
      delete :destroy, session: login_as_session
      expect(session[:admin_id]).to be_nil
      expect(session[:admin_login_token]).to be_nil
    end

    it 'logs in as admin user' do
      delete :destroy, session: login_as_session
      expect(session[:user_id]).to eq(admin_user.id)
    end

    it 'sets the login token' do
      delete :destroy, session: login_as_session
      expect(session[:user_login_token]).to eq(admin_user.login_token)
    end

    it 'clears the user_circumstance' do
      delete :destroy, session: login_as_session
      expect(session[:user_circumstance]).to be_nil
    end

    it 'redirects to the target admin user page' do
      delete :destroy, session: login_as_session
      expect(response).to redirect_to(admin_user_path(target_user))
    end

    shared_examples 'does not revert' do
      it 'signs out' do
        delete :destroy, session: login_as_session
        expect(session[:user_id]).to be_nil
        expect(session[:admin_id]).to be_nil
      end

      it 'redirects to sign in' do
        delete :destroy, session: login_as_session
        expect(response).to redirect_to(signin_path)
      end
    end

    context 'when not in "Log in as"' do
      before { login_as_session.delete(:user_circumstance) }
      include_examples 'does not revert'
    end

    context 'when the admin role has been removed' do
      before { admin_user.remove_role(:admin) }
      include_examples 'does not revert'
    end

    context 'when the admin password has been changed' do
      before do
        login_as_session
        admin_user.update!(password: 'a new secure password')
      end

      include_examples 'does not revert'
    end

    context 'when admins must use two factor auth' do
      before do
        allow(AlaveteliConfiguration).
          to receive(:enable_two_factor_auth).and_return(true)
        AdminController.require_two_factor_auth = true
      end

      after do
        AdminController.require_two_factor_auth = false
      end

      include_examples 'does not revert'

      context 'with an admin with two factor auth' do
        let(:admin_user) { FactoryBot.create(:admin_user, :enable_totp) }

        it 'logs in as admin user' do
          delete :destroy, session: login_as_session
          expect(session[:user_id]).to eq(admin_user.id)
        end
      end
    end
  end
end
