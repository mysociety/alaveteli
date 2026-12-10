##
# Allow admins to change the prominence of an OutgoingMessage.
#
class Admin::OutgoingMessages::ProminenceController < AdminController
  include Admin::ProminenceEditable

  before_action :set_outgoing_message, :set_info_request
  before_action :check_info_request

  private

  def prominent
    @outgoing_message
  end

  def prominent_path
    edit_admin_outgoing_message_path(@outgoing_message)
  end

  def set_outgoing_message
    @outgoing_message = OutgoingMessage.find(params[:outgoing_message_id])
  end

  def set_info_request
    @info_request = @outgoing_message&.info_request
  end
end
