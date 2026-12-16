# Allow admins to change the prominence of an FoiAttachment
class Admin::FoiAttachments::ProminenceController < AdminController
  include Admin::ProminenceEditable

  before_action :set_foi_attachment, :set_incoming_message, :set_info_request
  before_action :check_info_request

  private

  def prominent
    @foi_attachment
  end

  def prominent_path
    edit_admin_foi_attachment_path(@foi_attachment)
  end

  def set_foi_attachment
    @foi_attachment = FoiAttachment.find(params[:foi_attachment_id])
  end

  def set_incoming_message
    @incoming_message = @foi_attachment&.incoming_message
  end

  def set_info_request
    @info_request = @incoming_message&.info_request
  end
end
