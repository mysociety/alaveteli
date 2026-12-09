# Rack Middleware to prevent setting a session cookie when there's no data to
# store in it.
class StripEmptySessions
  ENV_SESSION_KEY = 'rack.session'.freeze
  HTTP_SET_COOKIE = 'set-cookie'.freeze
  STRIPPABLE_KEYS = %w(session_id _csrf_token locale)

  def initialize(app, options = {})
    @app = app
    @options = options
  end

  def call(env)
    status, headers, body = @app.call(env)

    session_data = env[ENV_SESSION_KEY]
    key = cookie_key(headers)

    if session_data && key && strippable?(session_data)
      cookies = strip_session_cookie(headers[key])
      if cookies.empty?
        headers.delete(key)
      else
        headers[key] = cookies
      end
    end

    [status, headers, body]
  end

  private

  # Rack 3 requires lower case header names, earlier versions capitalise them.
  def cookie_key(headers)
    headers.keys.find { |key| key.casecmp?(HTTP_SET_COOKIE) }
  end

  def strippable?(session_data)
    (session_data.keys - STRIPPABLE_KEYS).empty?
  end

  # Rack 3 lets `set-cookie` hold an array of cookies, earlier versions join
  # them with newlines.
  def strip_session_cookie(cookies)
    return reject_session(cookies) if cookies.is_a?(Array)

    reject_session(cookies.split("\n")).join("\n")
  end

  def reject_session(cookies)
    cookies.reject { |cookie| cookie.start_with?("#{@options[:key]}=") }
  end
end
