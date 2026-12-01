module AuthenticationHelpers
  def sign_in(user)
    session[:user_id] = user&.id
    session[:user_login_token] = user&.login_token
  end
end

RSpec.configure do |config|
  config.include AuthenticationHelpers, type: :controller

  # Skip admin auth in admin controller specs. Specs that test it call
  # `allow(controller).to receive(:authenticate).and_call_original`.
  config.before(type: :controller) do
    next unless described_class.is_a?(Class)
    next unless described_class < AdminController

    allow(controller).to receive(:authenticate) do
      session[:using_admin] = 1
      session[:admin_name] = 'admin'
    end
  end
end
