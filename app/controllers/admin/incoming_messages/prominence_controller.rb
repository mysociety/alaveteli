##
# Allow admins to change the prominence of an IncomingMessage.
#
class Admin::IncomingMessages::ProminenceController < AdminController
  include Admin::ProminenceEditable

  before_action :set_incoming_message, :set_info_request
  before_action :check_info_request

  private

  def prominent
    @incoming_message
  end

  def prominent_path
    edit_admin_incoming_message_path(@incoming_message)
  end

  def set_incoming_message
    @incoming_message = IncomingMessage.find(params[:incoming_message_id])
  end

  def set_info_request
    @info_request = @incoming_message&.info_request
  end
end
