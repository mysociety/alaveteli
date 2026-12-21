# Various methods for handling `FoiAttachment` records associated with
# `IncomingMessage` records
module IncomingMessage::Attachments
  extend ActiveSupport::Concern

  UnableToExtractAttachments = Class.new(StandardError)

  MAX_ATTACHMENT_TEXT_CLIPPED = 1_000_000 # 1Mb ish

  included do
    has_many :foi_attachments,
             -> { order(:id) },
             inverse_of: :incoming_message,
             dependent: :destroy,
             autosave: true
  end

  class_methods do
    # And look up by URL part number and display filename to get an attachment
    # TODO: relies on extract_attachments calling
    # MailHandler.ensure_parts_counted
    # The filename here is passed from the URL parameter, so it's the
    # display_filename rather than the real filename.
    # rubocop:disable Layout/LineLength
    def get_attachment_by_url_part_number_and_filename(attachments, found_url_part_number, display_filename)
      # rubocop:enable Layout/LineLength
      attachment_by_part_number = attachments.detect do |a|
        a.url_part_number == found_url_part_number
      end

      filename_matches =
        attachment_by_part_number &&
        attachment_by_part_number.display_filename == display_filename

      if filename_matches
        # Then the filename matches, which is fine:
        attachment_by_part_number
      else
        # Otherwise if the URL part number and filename don't
        # match - this is probably due to a reparsing of the
        # email.  In that case, try to find a unique matching
        # filename from any attachment.
        attachments_by_filename = attachments.select do |a|
          a.display_filename == display_filename
        end

        attachments_by_filename[0] if attachments_by_filename.length == 1
      end
    end

    # rubocop:disable Layout/LineLength
    def get_attachment_by_url_part_number_and_filename!(attachments, found_url_part_number, display_filename)
      # rubocop:enable Layout/LineLength
      attachment = get_attachment_by_url_part_number_and_filename(
        attachments, found_url_part_number, display_filename
      )

      return unless attachment

      # check filename in URL matches that in database (use a censor rule if you
      # want to change a filename)
      if attachment.display_filename != display_filename &&
         attachment.old_display_filename != display_filename
        msg = 'please use same filename as original file has, display: '
        msg += "'#{ attachment.display_filename }' "
        msg += 'old_display: '
        msg += "'#{ attachment.old_display_filename }' "
        msg += 'original: '
        msg += "'#{ display_filename }'"
        raise ActiveRecord::RecordNotFound, msg
      end

      attachment
    end
  end

  def get_attachments_for_display # rubocop:disable Naming/AccessorMethodName
    parse_raw_email
    # return what user would consider attachments, i.e. not the main body
    main_part = get_main_body_text_part
    attachments = []
    foi_attachments.each do |attachment|
      attachments << attachment if attachment != main_part
    end
    attachments
  end

  def extract_attachments!
    extract_attachments
    save!
  end

  # Returns text version of attachment text
  # TODO: This could be a private method – it is only called by IncomingMessage
  # and is directly tested.
  def get_attachment_text_full # rubocop:disable Naming/AccessorMethodName
    text = _get_attachment_text_internal

    # This can be useful for memory debugging
    # puts 'xxx ' + MySociety::DebugHelpers.allocated_string_size_around_gc

    # Save clipped version for snippets
    if cached_attachment_text_clipped.nil?
      clipped = text[0..MAX_ATTACHMENT_TEXT_CLIPPED].delete("\0")
      self.cached_attachment_text_clipped = clipped
      save!
    end

    text
  end

  # Returns a version reduced to a sensible maximum size - this
  # is for performance reasons when showing snippets in search results.
  def get_attachment_text_clipped # rubocop:disable Naming/AccessorMethodName
    if cached_attachment_text_clipped.nil?
      # As side effect, get_attachment_text_full makes snippet text
      attachment_text = get_attachment_text_full
      raise "internal error" if cached_attachment_text_clipped.nil?
    end

    cached_attachment_text_clipped
  end

  # Returns an Array of file extensions of attachments to this message.
  # Defaults to the normal extension for known mime type, otherwise uses other
  # extensions.
  def get_present_file_extensions # rubocop:disable Naming/AccessorMethodName
    ret = {}

    get_attachments_for_display.each do |attachment|
      ext = AlaveteliFileTypes.mimetype_to_extension(attachment.content_type)
      if ext.nil? && !attachment.filename.nil?
        ext = File.extname(attachment.filename).gsub(/^[.]/, "")
      end
      ret[ext] = 1 unless ext.nil?
    end

    ret.keys
  end

  def locked?
    foi_attachments.locked.any?
  end

  def lock_all_attachments(editor:, reason:, **event)
    transaction do
      foi_attachments.each { _1.lock!(**event, editor: editor, reason: reason) }
    end

    # We need to expire the attachments after _all_ have been locked to ensure
    # the expiry process doesn't clear masks of all but the first attachment
    # before they are locked. If this happens then the attachments are locked in
    # an unmasked state.
    foi_attachments.each(&:expire)

    true
  rescue ActiveRecord::RecordInvalid
    false
  end

  def all_attachments_masked_or_erased?
    foi_attachments.unmasked.not_erased.none?
  end

  # detect some common error messages (the ones sent by SMTP servers)
  def error_message?
    sender_email = from_email.downcase
    sender_email.start_with?('postmaster@') ||
      sender_email.start_with?('mailer-daemon') ||
      (sender_email.start_with?('mdaemon@') &&
         subject.downcase.include?('utilisateur inconnu'))
  end

  # determine if a message was sent by CADA
  def from_cada?
    [
     "salsa@cada.fr",
     "salsa@saisines-cada.fr",
     "cada@cada.fr",
     "cada@cada.pm.gouv.fr"
    ].include?(from_email)
  end

  private

  def _get_attachment_text_internal
    # Extract text from each attachment
    get_attachments_for_display.reduce('') do |memo, attachment|
      next memo if Ability.guest.cannot?(:read, attachment)
      next memo if attachment.masking_failed?

      text = attachment.body_to_text

      # NOTE: The redaction is recorded on `FoiAttachment#body_to_text` here
      # since this differs from `FoiAttachment#body`. This is text extracted
      # from the already masked body, so a rule can match here having found
      # nothing to match in the body itself.
      unless attachment.locked?
        text = attachment.apply_masks(
          text,
          'text/html',
          redacted_attribute: :body_to_text
        )
      end

      memo += text
    rescue FoiAttachment::MaskingError
      memo
    end
  end

  # rubocop:disable Lint::UnderscorePrefixedVariableName
  def extract_attachments
    raw_email_ensure_not_erased!

    _mail = raw_email.mail!
    attachment_attributes = MailHandler.get_attachment_attributes(_mail)
    attachment_attributes = attachment_attributes.inject({}) do |memo, attrs|
      attrs.delete(:original_body)
      memo[attrs[:hexdigest]] = attrs
      memo
    end

    attachments = attachment_attributes.map do |hexdigest, attrs|
      build_attachment(hexdigest, attrs)
    end

    # Get the main body part from the set of attachments not from the
    # foi_attachments association - some of the total set of foi_attachments may
    # now be obsolete. Sometimes (e.g. when parsing mail from Apple Mail) we can
    # end up with less attachments because the hexdigest of an attachment is
    # identical.
    main_part = get_main_body_text_part(attachments)

    # We don't use get_main_body_text_internal, as we want to avoid charset
    # conversions, since _uudecode_attachments needs to deal with those.
    # e.g. for https://secure.mysociety.org/admin/foi/request/show_raw_email/24550
    if main_part
      c = _mail.count_first_uudecode_count
      main_body = attachment_attributes.dig(main_part.hexdigest, :body)
      attachments += _uudecode_attachments(main_body.b, c)
    end

    # Purge old public attachments that will be rebuilt with a new hexdigest
    old_attachments = (foi_attachments - attachments)

    non_public_old_attachments = old_attachments.reject(&:is_public?)
    if non_public_old_attachments.any?
      # if there are non public attachments error as we don't want to re-build
      # and lose the prominence as this will make them public
      raise UnableToExtractAttachments, "unable to extract attachments due " \
        "to prominence of attachments " \
        "(ID=#{non_public_old_attachments.map(&:id).join(', ')})"
    end

    locked_old_attachments = old_attachments.select(&:locked?)
    if locked_old_attachments.any?
      # if there are locked attachments error as we don't want to re-build and
      # lose any changes made outside Alaveteli
      raise UnableToExtractAttachments, "unable to extract attachments due " \
        "to locked attachments " \
        "(ID=#{locked_old_attachments.map(&:id).join(', ')})"
    end

    old_attachments.each(&:mark_for_destruction)
  end
  # rubocop:enable Lint::UnderscorePrefixedVariableName

  # Returns attachments that are uuencoded in main body part
  def _uudecode_attachments(text, start_part_number)
    MailHandler.uudecode(text, start_part_number).map do |attrs|
      build_attachment(attrs.delete(:hexdigest), attrs)
    end
  end

  # Only a new attachment takes the body from the raw email. Setting it on an
  # existing one uploads it at once, over any masked or replaced file.
  def build_attachment(hexdigest, attrs)
    attachment = foi_attachments.find_or_initialize_by(hexdigest: hexdigest)
    attachment.attributes = attrs.except(:body)
    attachment.body = attrs[:body] if attachment.new_record?
    attachment
  end
end
