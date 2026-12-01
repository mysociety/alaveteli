##
# Checks the signed in user of a session against the admin rules of
# AdminController, for code that runs outside it. An admin without 2FA is
# not valid.
#
class AdminSession
  def initialize(session)
    @session = session
  end

  def admin?
    return false unless user

    user.active? && user.is_admin?
  end

  def valid?
    admin? && two_factor_auth?
  end

  private

  def user
    @user ||= User.authenticate_from_session(@session)
  end

  def two_factor_auth?
    return true unless AdminController.require_two_factor_auth
    return true unless AlaveteliConfiguration.enable_two_factor_auth

    user.totp?
  end
end
