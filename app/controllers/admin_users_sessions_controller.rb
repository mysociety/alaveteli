# app/controllers/admin_users_sessions_controller.rb:
# Controller for logging in as another user
#
# Copyright (c) 2017 UK Citizens Online Democracy. All rights reserved.
# Email: hello@mysociety.org; WWW: http://www.mysociety.org/

class AdminUsersSessionsController < AdminController
  # During "Log in as", the signed in user is not the admin, so destroy checks
  # the admin who started "Log in as" instead.
  skip_before_action :authenticate, :enforce_two_factor_auth, only: :destroy

  def create
    # Don't use @user as that is any logged in user
    @user_to_login_as = User.find(params[:id])

    if cannot? :login_as, @user_to_login_as
      msg = "You don't have permission to log in as #{ @user_to_login_as.name }"
      return redirect_to admin_user_path(@user_to_login_as), error: msg
    end

    @user_to_login_as.confirm!

    session[:admin_id] = current_user.id
    session[:admin_login_token] = current_user.login_token
    session[:user_id] = @user_to_login_as.id
    session[:user_login_token] = @user_to_login_as.login_token
    session[:user_circumstance] = 'login_as'

    redirect_to user_path(@user_to_login_as)
  end

  def destroy
    @admin_to_revert_to = admin_to_revert_to

    unless @admin_to_revert_to
      clear_session_credentials
      return redirect_to signin_path
    end

    sign_in(@admin_to_revert_to)

    redirect_to admin_user_path(current_user)
  end

  private

  def admin_to_revert_to
    return unless session[:user_circumstance] == 'login_as'

    admin_session = AdminSession.new(
      user_id: session[:admin_id],
      user_login_token: session[:admin_login_token]
    )
    return unless admin_session.valid?

    User.find(session[:admin_id])
  end
end
