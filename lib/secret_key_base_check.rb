##
# Stops the app from serving requests with a secret key base that is short
# or public. Anyone who knows the secret can forge sessions and signed
# messages.
#
class SecretKeyBaseCheck
  class InsecureSecretError < StandardError; end

  MINIMUM_LENGTH = 64

  # Values that are in the source code or the docs
  PUBLIC_VALUES = [
    'your secret key here, make it long and random',
    'this default is insecure as code is open source, please override for ' \
    'live sites in config/general; this will do for local development',
    'uIngVC238Jn9NsaQizMNf89pliYmDBFugPjHS2JJmzOp8'
  ].freeze

  def self.verify!(secret)
    new(secret).verify!
  end

  def self.secure_or_generate(secret)
    new(secret).secure? ? secret : SecureRandom.hex(64)
  end

  def initialize(secret)
    @secret = secret.to_s
  end

  def verify!
    return if secure?

    raise InsecureSecretError, <<~MSG.squish
      The secret key base is short or public, so anyone can forge sessions.
      Run `bin/rails secret` to make a new secret. Then set it as
      secret_key_base with `bin/rails credentials:edit`.
    MSG
  end

  def secure?
    @secret.length >= MINIMUM_LENGTH && !PUBLIC_VALUES.include?(@secret)
  end
end
