##
# Job to expire InfoRequest objects. Can expire single requests, all requests or
# a collection of requests through an model associations.
#
# Examples:
#   InfoRequest::ExpireJob.perform(InfoRequest.first)
#   InfoRequest::ExpireJob.perform(InfoRequest, :all)
#   InfoRequest::ExpireJob.perform(PublicBody.first, :info_requests)
#
class InfoRequest::ExpireJob < ApplicationJob
  queue_as :xapian

  def perform(object, method = nil)
    return expire(object) if object.is_a?(InfoRequest)

    if object == InfoRequest && method == :all
      enumerator = InfoRequest.all
    else
      association = object.association(method)
      enumerator = association.reader if association.klass == InfoRequest
    end

    enumerator.find_each { |request| perform(request) }
  end

  private

  # The JSON of a message is made from the text that expiring clears, so clear
  # it from Varnish afterwards or the old text could be cached again.
  def expire(info_request)
    info_request.expire
    return unless AlaveteliConfiguration.enable_message_json

    NotifyCacheJob.perform_later(info_request)
  end
end
