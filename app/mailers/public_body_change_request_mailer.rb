# Emails about PublicBodyChangeRequests.
class PublicBodyChangeRequestMailer < ApplicationMailer
  # Send a request to the administrator to add a new PublicBody.
  def add_public_body(change_request)
    subject = _("Add authority - {{public_body_name}}",
                public_body_name: change_request.public_body_name.html_safe)

    change_request_message(change_request, 'add_public_body', subject)
  end

  # Send a request to the administrator to update the email of an existing
  # PublicBody.
  def update_public_body(change_request)
    subject = _("Update email address - {{public_body_name}}",
                public_body_name: change_request.public_body.name.html_safe)

    change_request_message(change_request, 'update_public_body', subject)
  end

  private

  def change_request_message(change_request, template, subject)
    @change_request = change_request

    # From is an address we control so that strict DMARC senders don't get
    # refused
    from_address = MailHandler.address_from_name_and_email(
      @change_request.get_user_name,
      blackhole_email)

    reply_to_address = MailHandler.address_from_name_and_email(
      @change_request.get_user_name,
      @change_request.get_user_email)

    set_reply_to_headers('Reply-To' => reply_to_address)

    mail(from: from_address,
         to: contact_from_name_and_email,
         subject: subject.to_str,
         template_name: template)
  end
end
