##
# Controller to serve the individual messages of a request as JSON.
#
# Only serves what a signed out visitor can read on the request page, so the
# response is the same for everyone and safe to cache.
#
class RequestMessagesController < ApplicationController
  # Varnish won't cache a response that sets the locale cookie
  skip_before_action :html_response, :store_gettext_locale

  before_action :check_message_json_config
  before_action :set_no_crawl_headers
  before_action :find_info_request

  def incoming
    render_message @info_request.incoming_messages.find(params[:id])
  end

  def outgoing
    render_message @info_request.outgoing_messages.find(params[:id])
  end

  private

  def check_message_json_config
    return if AlaveteliConfiguration.enable_message_json

    raise ActiveRecord::RecordNotFound, 'Page not enabled'
  end

  def find_info_request
    @info_request = InfoRequest.find_by!(url_title: params[:request_url_title])
  end

  def render_message(message)
    if message.erased? || Ability.guest.cannot?(:read, message)
      return render_hidden
    end

    medium_cache
    render json: message.json_for_api
  end
end
