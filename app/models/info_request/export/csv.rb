##
# Returns a CSV describing each of a collection of InfoRequests.
#
class InfoRequest::Export::Csv
  include Rails.application.routes.url_helpers
  default_url_options[:host] = AlaveteliConfiguration.domain

  attr_reader :info_requests

  def initialize(info_requests)
    @info_requests = info_requests
  end

  def contents
    @contents ||= info_requests.
      includes(public_body: :translations).map do |info_request|
      url = show_request_url(info_request.url_title)
      status = InfoRequest::State.short_description(
        info_request.calculate_status(true)
      )

      { request_url: url,
        authority_name: info_request.public_body.name,
        number_of_replies: info_request.incoming_messages.size,
        request_status: status,
        request_title: info_request.title,
        request_submitted_at:
          info_request.created_at.strftime('%Y-%m-%d %H:%M:%S') }
    end
  end

  def to_csv
    CSV.generate do |csv|
      csv << contents.first.keys.map(&:to_s) if contents.first
      contents.each { |d| csv << d.values }
    end
  end
end
