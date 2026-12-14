##
# Produces one kind of Insight for a message by calling the Insights service.
#
class InsightJob < ApplicationJob
  queue_as :insights

  discard_on InsightsService::RejectedError do |job, error|
    Rails.logger.warn("#{job.class} discarded: #{error.message}")
  end

  def perform(subject, kind)
    Insight.find_or_initialize_by(subject: subject, kind: kind).produce
  end
end
