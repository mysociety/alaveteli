# This file is used by Rack-based servers to start the application.

require_relative "config/environment"

# Only the web server loads this file, so rake tasks that fix the secret
# still run. Development and test use a local secret.
unless Rails.env.local?
  SecretKeyBaseCheck.verify!(Rails.application.secret_key_base)
end

run Rails.application
Rails.application.load_server
