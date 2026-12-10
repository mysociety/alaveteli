##
# Handles relevant InfoRequestEvent records on the associated InfoRequest.
#
module OutgoingMessage::Eventable
  extend ActiveSupport::Concern

  def update_and_log_event(event: {}, options: {}, **params)
    update_and_log_event!(event: event, options: options, **params)
    true
  rescue ActiveRecord::RecordInvalid
    false
  end

  def update_and_log_event!(event: {}, options: {}, **params)
    options[:skip_body_logging] ||= false

    old_tag_string = tag_string

    transaction do
      update!(params)

      log_event(
        'edit_outgoing',
        event.merge(
          outgoing_message_id: id,
          old_body: options[:skip_body_logging] ? nil : body_previously_was,
          body: options[:skip_body_logging] ? nil : raw_body,
          body_changed: body_previously_changed?,
          old_prominence: prominence_previously_was,
          prominence: prominence,
          old_prominence_reason: prominence_reason_previously_was,
          prominence_reason: prominence_reason,
          old_tag_string: old_tag_string,
          tag_string: tag_string
        )
      )
    end
  end
end
