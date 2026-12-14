require 'net/http'

##
# A client for the Insights service. The service runs models over the text
# of requests and responses, and returns structured JSON. It is based on
# mysociety/llm-management.
#
class InsightsService
  ##
  # Raised when the service replies with an error status.
  #
  class Error < StandardError
    attr_reader :status

    def initialize(message, status:)
      super(message)
      @status = status
    end
  end

  ##
  # Raised when the service rejects the input, so a retry would fail too.
  #
  class RejectedError < Error; end

  # The service sends 408 when a request body times out and 429 when it is
  # busy. Any other 4xx status means a retry will fail too.
  RETRYABLE_STATUSES = [408, 429].freeze

  def initialize(
    url: ENV['INSIGHTS_SERVICE_URL'],
    token: Rails.application.credentials.dig(:insights_service, :token),
    timeout: 60
  )
    @url = url.to_s.chomp('/')
    @token = token
    @timeout = timeout
  end

  def call(endpoint, **payload)
    uri = URI("#{@url}/endpoint/foi/#{endpoint}")

    request = Net::HTTP::Post.new(uri, 'Content-Type' => 'application/json')
    request['Authorization'] = "Bearer #{@token}" if @token.present?
    request.body = payload.to_json

    response = Net::HTTP.start(
      uri.hostname, uri.port,
      use_ssl: uri.is_a?(URI::HTTPS), read_timeout: @timeout
    ) { |http| http.request(request) }

    raise error(endpoint, response) unless response.is_a?(Net::HTTPSuccess)

    JSON.parse(response.body)
  end

  private

  # The body is left out, as it can echo the text of the message
  def error(endpoint, response)
    status = response.code.to_i
    klass = rejected?(status) ? RejectedError : Error
    klass.new("Insights service #{endpoint} returned #{status}", status: status)
  end

  def rejected?(status)
    (400..499).cover?(status) && RETRYABLE_STATUSES.exclude?(status)
  end
end
