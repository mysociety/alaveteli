##
# Allow admins to change the prominence of an InfoRequest.
#
class Admin::InfoRequests::ProminenceController < AdminController
  include Admin::ProminenceEditable

  before_action :set_info_request, :check_info_request

  private

  def prominent
    @info_request
  end

  def prominent_path
    admin_request_path(@info_request)
  end

  def set_info_request
    @info_request = InfoRequest.find(params[:request_id])
  end
end
