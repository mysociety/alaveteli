class InfoRequest
  module State
    def self.all
      states = [
        'waiting_response',
        'waiting_clarification',
        'gone_postal',
        'not_held',
        'rejected', # this is called 'refused' in UK FOI law and the user interface, but 'rejected' internally for historic reasons
        'successful',
        'partially_successful',
        'internal_review',
        'error_message',
        'requires_admin',
        'user_withdrawn',
        'attention_requested',
        'vexatious',
        'not_foi'
      ]
      if InfoRequest.custom_states_loaded
        states += InfoRequest.theme_extra_states
      end
      states
    end

    def self.unhappy
      %w(partially_successful rejected waiting_response_very_overdue)
    end

    # states which require administrator action (hence email administrators
    # when they are entered, and offer state change dialog to them)
    def self.requires_admin_states
      %w(requires_admin error_message attention_requested)
    end

    # states which only an admin can put a request into, and from which a
    # normal user can't get the request out again
    def self.admin_states
      %w[not_foi vexatious]
    end

    # states which indicate the request has been reported for administrator
    # attention
    def self.reported_states
      %w[attention_requested requires_admin]
    end

    def self.valid?(state)
      all.include?(state)
    end

    # Display version of status
    def self.get_status_description(status)
      descriptions = {
        'waiting_classification' => _("Awaiting classification"),
        'waiting_response' => _("Awaiting response"),
        'waiting_response_overdue' => _("Delayed"),
        'waiting_response_very_overdue' => _("Long overdue"),
        'not_held' => _("Information not held"),
        'rejected' => _("Refused"),
        'partially_successful' => _("Partially successful"),
        'successful' => _("Successful"),
        'waiting_clarification' => _("Waiting clarification"),
        'gone_postal' => _("Handled by postal mail"),
        'internal_review' => _("Awaiting internal review"),
        'error_message' => _("Delivery error"),
        'requires_admin' => _("Unusual response"),
        'attention_requested' => _("Reported for administrator attention"),
        'user_withdrawn' => _("Withdrawn by the requester"),
        'vexatious' => _("Considered by administrators as vexatious"),
        'not_foi' => _("Considered by administrators as not an FOI request")
      }
      if descriptions[status]
        descriptions[status]
      elsif InfoRequest.respond_to?(:theme_display_status)
        InfoRequest.theme_display_status(status)
      else
        raise _("unknown status {{status}}", status: status)
      end
    end

    def self.short_description(state)
      descriptions = {
            'waiting_classification'        => _("Needs status update"),
            'waiting_response'              => _("Awaiting response"),
            'waiting_response_overdue'      => _("Delayed"),
            'waiting_response_very_overdue' => _("Long overdue"),
            'not_held'                      => _("Information not held"),
            'rejected'                      => _("Refused"),
            'partially_successful'          => _("Partially successful"),
            'successful'                    => _("Successful"),
            'waiting_clarification'         => _("Awaiting clarification"),
            'gone_postal'                   => _("Handled by postal mail"),
            'internal_review'               => _("Awaiting internal review"),
            'error_message'                 => _("Delivery error"),
            'requires_admin'                => _("Requires admin attention"),
            'attention_requested'           => _("Reported"),
            'user_withdrawn'                => _("Withdrawn"),
            'vexatious'                     => _("Vexatious"),
            'not_foi'                       => _("Not an FOI request")
          }
      if descriptions[state]
        descriptions[state]
      elsif InfoRequest.respond_to?(:theme_short_description)
        InfoRequest.theme_short_description(state)
      else
        raise _("unknown status {{state}}", state: state)
      end
    end

    def self.phases
      [
        { capital_label: _('Awaiting response'),
          label: _('awaiting response'),
          scope: :awaiting_response,
          param: 'awaiting-response' },
        { capital_label: _('Delayed'),
          label: _('overdue'),
          scope: :overdue,
          param: 'overdue' },
        { capital_label: _('Long overdue'),
          label: _('very overdue'),
          scope: :very_overdue,
          param: 'very-overdue' },
        { capital_label: _('Response received'),
          label: _('response received'),
          scope: :response_received,
          param: 'response-received' },
        { capital_label: _('Clarification needed'),
          label: _('clarification needed'),
          scope: :clarification_needed,
          param: 'clarification-needed' },
        { capital_label: _('Complete'),
          label: _('complete'),
          scope: :complete,
          param: 'complete' },
        { capital_label: _('Other'),
          label: _('other'),
          scope: :other,
          param: 'other' }
        ]
    end

    def self.phase_params
      Hash[phases.map { |atts| [ atts[:scope], atts[:param] ] }]
    end
  end
end
