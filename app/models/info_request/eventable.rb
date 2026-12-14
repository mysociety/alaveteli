##
# Handles relevant InfoRequestEvent records on the InfoRequest.
#
module InfoRequest::Eventable
  extend ActiveSupport::Concern

  def update_and_log_event(event: {}, **params)
    update_and_log_event!(event: event, **params)
    true
  rescue ActiveRecord::RecordInvalid
    false
  end

  def update_and_log_event!(event: {}, **params)
    transaction do
      update!(params)

      log_event(
        'edit',
        event.merge(
          old_prominence: prominence_previously_was,
          prominence: prominence,
          old_prominence_reason: prominence_reason_previously_was,
          prominence_reason: prominence_reason
        )
      )
    end
  end
end
