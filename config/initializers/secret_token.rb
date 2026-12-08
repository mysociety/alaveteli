Rails.application.credentials.secret_key_base ||=
  AlaveteliConfiguration.secret_key_base.presence
