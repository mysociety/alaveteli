module InfoRequestHelper
  include ConfigHelper
  include DateTimeHelper
  include LinkToHelper

  def status_text(info_request, opts = {})
    if info_request.awaiting_description
      status = "awaiting_description"
    else
      status = info_request.calculate_status
    end
    method = "status_text_#{ status }"
    if respond_to?(method, true)
      send(method, info_request, opts)
    else
      custom_state_description(info_request, opts)
    end
  end

  def all_successful_requests?(requests)
    requests.any? && requests.all? do |request|
      %w[successful partially_successful].include?(request.calculate_status)
    end
  end

  def js_correspondence_navigation
    css_class = 'js-request-navigation request-navigation'

    data_attrs = {
      next_text: _('Next message'),
      prev_text: _('Previous message'),
      status_text: _('Message {{current_message}} of {{total_messages}}',
                     current_message: '[[x]]',
                     total_messages: '[[y]]')
    }

    tag.div class: css_class, data: data_attrs
  end

  private

  def status_text_awaiting_description(info_request, opts = {})
    new_responses_count = opts.fetch(:new_responses_count, 0)
    is_owning_user = opts.fetch(:is_owning_user, false)
    render_to_file = opts.fetch(:render_to_file, false)
    old_unclassified = opts.fetch(:old_unclassified, false)

    if is_owning_user && !info_request.is_external? && !render_to_file
      status_text_awaiting_description_owner_please_answer(
        new_responses_count)
    elsif old_unclassified
      status_text_awaiting_description_old_unclassified(
        new_responses_count)
    else
      status_text_awaiting_description_other(info_request,
                                                    new_responses_count)
    end
  end

  def status_text_waiting_response(info_request, _opts = {})
    str = _('Currently <strong>waiting for a response</strong> from ' \
            '{{public_body_link}}, they should respond promptly and',
            public_body_link: public_body_link(info_request.public_body))
    str += ' '
    str += _('normally')
    str += ' '
    str += _('no later than')
    str += ' '
    str += content_tag(:strong,
                       simple_date(info_request.date_response_required_by))
    str += ' '
    str += "("
    str += details_help_link(info_request.public_body)
    str += ")."
  end

  def status_text_waiting_response_overdue(info_request, _opts = {})
    str = _('Response to this request is <strong>delayed</strong>.')
    str += ' '
    if info_request.public_body.not_subject_to_law?
      str += _('Although not legally required to do so, we would have ' \
               'expected {{public_body_link}} to have responded by ',
               public_body_link: public_body_link(info_request.public_body))
    else
      str += _('By law, {{public_body_link}} should normally have responded ' \
               '<strong>promptly</strong> and',
               public_body_link: public_body_link(info_request.public_body))
      str += ' '
      str += _('by')
      str += ' '
    end
    str += content_tag(:strong,
                       simple_date(info_request.date_response_required_by))
    str += ' '
    str += "("
    str += details_help_link(info_request.public_body)
    str += ")"
  end

  def status_text_waiting_response_very_overdue(info_request, _opts = {})
    str = _('Response to this request is <strong>long overdue</strong>.')
    str += ' '
    if info_request.public_body.not_subject_to_law?
      str += _('Although not legally required to do so, we would have ' \
               'expected {{public_body_link}} to have responded by now',
               public_body_link: public_body_link(info_request.public_body))
    else
      str += _('By law, under all circumstances, {{public_body_link}} should ' \
               'have responded by now',
               public_body_link: public_body_link(info_request.public_body))
    end
    str += ' '
    str += "("
    str += details_help_link(info_request.public_body)
    str += ")."

    unless info_request.is_external? ||
           info_request.public_body.no_internal_review?
      str += ' '
      str += _('You can <strong>complain</strong> by')
      str += ' '
      str += link_to(
        _('requesting an internal review'),
        new_request_followup_path(
          info_request.url_title, internal_review: 1
        )
      )
      str += '.'
    end

    str
  end

  def status_text_not_held(info_request, _opts = {})
    _('{{authority_name}} <strong>did not have</strong> the information ' \
      'requested.',
      authority_name: public_body_link(info_request.public_body))
  end

  def status_text_rejected(info_request, _opts = {})
    _('The request was <strong>refused</strong> by {{authority_name}}.',
      authority_name: public_body_link(info_request.public_body))
  end

  def status_text_successful(_info_request, _opts = {})
    _('The request was <strong>successful</strong>.')
  end

  def status_text_partially_successful(_info_request, _opts = {})
    _('The request was <strong>partially successful</strong>.')
  end

  def status_text_waiting_clarification(info_request, opts = {})
    is_owning_user = opts.fetch(:is_owning_user)

    str = ''.html_safe

    if is_owning_user && !info_request.is_external?
      str += _('{{authority_name}} is <strong>waiting for your clarification' \
               '</strong>.',
               authority_name: info_request.public_body.name)
      str += ' '
      str += _('Please')
      str += ' '
      str += link_to _("send a follow up message"),
                     respond_to_last_path(info_request)
      str += '.'
    else
      str += _('The request is <strong>waiting for clarification</strong>.')

      unless info_request.is_external?
        redirect_to = opts.fetch(:redirect_to)

        str += ' '
        str += _('If you are {{user_link}}, please',
                 user_link: user_link_for_request(info_request))
        str += ' '
        str += link_to _("sign in"), signin_path(r: redirect_to)
        str += ' '
        str += _('to send a follow up message.')
      end
    end

    str
  end

  def status_text_gone_postal(_info_request, _opts = {})
    _('The authority would like to / has <strong>responded by ' \
      'postal mail</strong> to this request.')
  end

  def status_text_internal_review(info_request, _opts = {})
    _('Waiting for an <strong>internal review</strong> by ' \
      '{{public_body_link}} of their handling of this request.',
      public_body_link: public_body_link(info_request.public_body))
  end

  def status_text_error_message(info_request, _opts = {})
    body = info_request.public_body
    _('There was a <strong>delivery error</strong> or similar, which ' \
      'needs fixing by the {{site_name}} team. Can you help by ' \
      '<a href="{{change_request_url}}">finding updated contact ' \
      'details</a>?',
      site_name: site_name,
      change_request_url: new_change_request_body_path(body: body.url_name))
  end

  def status_text_requires_admin(_info_request, _opts = {})
    _('This request has had an unusual response, and <strong>requires ' \
      'attention</strong> from the {{site_name}} team.',
      site_name: site_name)
  end

  def status_text_user_withdrawn(_info_request, _opts = {})
    _('This request has been <strong>withdrawn</strong> by the person ' \
      'who made it. There may be an explanation in the correspondence below.')
  end

  def status_text_attention_requested(_info_request, _opts = {})
    _('This request has been <strong>reported</strong> as needing ' \
      'administrator attention.')
  end

  def status_text_vexatious(_info_request, _opts = {})
    _('This request has been reviewed by an administrator and is ' \
       'considered to be vexatious')
  end

  def status_text_not_foi(_info_request, _opts = {})
    _('This request has been reviewed by an administrator and is ' \
      'considered not to be an FOI request')
  end

  def custom_state_description(info_request, _opts = {})
    render partial: 'general/custom_state_descriptions',
           locals: { status: info_request.calculate_status }
  end

  def status_text_awaiting_description_owner_please_answer(new_responses_count)
    n_('Please read the recent response and <strong>update the status</strong> ' \
          'so we know whether it contains useful information.',
       'Please read the recent responses and <strong>update the status</strong> ' \
          'so we know whether they contain useful information.',
        new_responses_count)
  end

  def status_text_awaiting_description_unknown
    _('This request has an <strong>unknown status</strong>.')
  end

  def status_text_awaiting_description_old_unclassified(new_responses_count)
    str = ''.html_safe
    str += status_text_awaiting_description_unknown
    str += ' '
    str += n_('We\'re waiting for someone to read a recent response and ' \
                'update the status accordingly. Perhaps ' \
                '<strong>you</strong> might like to help out by doing that?',
              'We\'re waiting for someone to read recent responses and ' \
                'update the status accordingly. Perhaps ' \
                '<strong>you</strong> might like to help out by doing that?',
              new_responses_count)
  end

  def status_text_awaiting_description_other(info_request, new_responses_count)
    n_('We\'re waiting for {{user}} to read a recent response and update ' \
         'the status.',
       'We\'re waiting for {{user}} to read recent responses and update ' \
         'the status.',
       new_responses_count,
       user: user_link_for_request(info_request))
  end

  def attachment_link(_incoming_message, attachment)
    img_filename = "icon_#{attachment.content_type.sub('/', '_')}_large.png"
    full_filename = File.expand_path(Rails.root.join('app',
                                                     'assets',
                                                     'images',
                                                     'content_type',
                                                     img_filename))
    image = if File.exist?(full_filename)
      "content_type/#{ img_filename }"
    else
      "content_type/icon_unknown.png"
    end

    link_to image_tag(image, class: "attachment__image",
                             alt: "Attachment"),
            attachment_path(attachment),
            'aria-hidden': true
  end

  def attachment_path(attachment, options = {})
    attachment_url(attachment, options.merge(only_path: true))
  end

  def attachment_url(attachment, options = {})
    attach_params = attachment_params(attachment, options)

    if options[:html] && public_token?
      share_attachment_as_html_url(*attach_params)
    elsif options[:html]
      get_attachment_as_html_url(*attach_params)
    elsif public_token?
      share_attachment_url(*attach_params)
    else
      get_attachment_url(*attach_params)
    end
  end

  def details_help_link(public_body)
    anchor =
      public_body.not_subject_to_law? ? 'authorities' : 'quickly_response'
    link_to _('details'), help_requesting_path(anchor: anchor)
  end

  def attachment_params(attachment, options = {})
    attach_params = {
      incoming_message_id: attachment.incoming_message_id,
      part: attachment.url_part_number,
      file_name: attachment.display_filename,
      only_path: options.fetch(:only_path, false)
    }
    if public_token?
      attach_params[:public_token] = public_token
    else
      attach_params[:request_url_title] = attachment.incoming_message.
        info_request.url_title
    end
    if options[:html]
      attach_params[:file_name] = "#{attachment.display_filename}.html"
    else
      attach_params[:file_name] = attachment.display_filename
      # This could be a filetype we normally strip cookies for
      # in varnish, so add a param to skip that
      if options.fetch(:cookie_passthrough, true)
        attach_params[:cookie_passthrough] = 1
      end
    end

    attach_params[:project_id] = @project.id if @project

    [attach_params.delete(:id), attach_params]
  end

  def public_token?
    defined?(public_token) && public_token.present?
  end
end
