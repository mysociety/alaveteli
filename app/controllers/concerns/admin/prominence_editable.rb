##
# Shared update action for admin controllers that change the prominence of a
# record and log the change on its InfoRequest.
#
# Usage:
#   class Admin::FoiAttachments::ProminenceController < AdminController
#     include Admin::ProminenceEditable
#
#     before_action :set_foi_attachment, :set_info_request
#     before_action :check_info_request
#
#     private
#
#     def prominent = @foi_attachment
#     def prominent_path = edit_admin_foi_attachment_path(@foi_attachment)
#   end
#
module Admin::ProminenceEditable
  extend ActiveSupport::Concern

  def update
    if prominent.update_and_log_event(
      **prominence_params,
      event: { editor: admin_current_user }
    )
      prominent.expire

      flash[:notice] = 'Prominence updated.'
    else
      flash[:error] = prominent.errors.full_messages.to_sentence
    end

    redirect_to prominent_path
  end

  private

  def prominence_params
    return { prominence: 'normal', prominence_reason: nil } if params[:reset]

    permitted = params.require(prominent.model_name.param_key).
      permit(:prominence, :prominence_reason)

    { prominence: permitted[:prominence],
      prominence_reason: permitted[:prominence_reason] }
  end

  def check_info_request
    return if can? :admin, @info_request

    raise ActiveRecord::RecordNotFound
  end
end
