# controllers/admin.rb:
# All admin controllers are derived from this.
#
# Copyright (c) 2009 UK Citizens Online Democracy. All rights reserved.
# Email: hello@mysociety.org; WWW: http://www.mysociety.org/

class AdminController < ApplicationController
  layout "admin"

  # Set `AdminController.require_two_factor_auth = true` in your theme to
  # require admins to have authenticator-app (TOTP) two factor enabled.
  class_attribute :require_two_factor_auth, default: false

  before_action :authenticate
  before_action :enforce_two_factor_auth, if: :require_two_factor_auth?

  # action to take if expecting an authenticity token and one isn't received
  def handle_unverified_request
    raise(ActionController::InvalidAuthenticityToken)
  end

  # For administration interface, return display name of authenticated user
  def admin_current_user
    current_user.url_name
  end

  def enforce_two_factor_auth
    # Nothing to enforce if two factor auth isn't enabled for the install.
    return unless AlaveteliConfiguration.enable_two_factor_auth
    return if current_user.totp?

    flash[:error] = _('Two factor authentication is required for ' \
                       'admins. Please enable it to continue.')
    redirect_to one_time_password_path
  end

  def authenticate
    if !authenticated?
      ask_to_login(
        web: _('To log into the administrative interface'),
        email: _('Then you can log into the administrative interface'),
        email_subject: _('Log into the admin interface'),
        user_name: 'a superuser'
      )
    elsif !admin_session.admin?
      session[:user_id] = nil
      authenticate
    end
  end
end
