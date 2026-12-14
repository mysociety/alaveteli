##
# Admin pages for the Insights on a request
#
class Admin::InsightsController < AdminController
  before_action :check_feature_enabled, :find_info_request
  before_action :find_insight, only: [:show, :destroy]

  def show
  end

  def create
    message = @info_request.incoming_messages.find(params[:incoming_message_id])
    InsightJob.perform_later(message, :automatic_response_detection)
    redirect_to admin_request_path(@info_request),
                notice: 'The message will be checked for an automatic ' \
                        'response. Reload the page to see the result.'
  end

  def destroy
    @insight.destroy
    redirect_to admin_request_path(@info_request),
                notice: 'Insight was successfully deleted.'
  end

  private

  def check_feature_enabled
    return if feature_enabled?(:insights)

    raise PermissionDenied
  end

  def find_info_request
    @info_request = InfoRequest.find(params[:info_request_id])
  end

  def find_insight
    @insight = @info_request.insights.find(params[:id])
  end
end
