# Various methods for handling the main body part of `IncomingMessage` records.
module IncomingMessage::MainBody
  extend ActiveSupport::Concern

  # Returns body text from main text part of email, converted to UTF-8, with
  # uudecode removed, emails and privacy sensitive things remove, censored, and
  # folded to remove excess quoted text (marked with FOLDED_QUOTED_SECTION)
  # TODO: returns a .dup of the text, so calling functions can in place modify
  # it
  def get_main_body_text_folded # rubocop:disable Naming/AccessorMethodName
    _cache_main_body_text if cached_main_body_text_folded.nil?
    normalize_percent_encoded_masks(cached_main_body_text_folded)
  end

  def get_main_body_text_unfolded # rubocop:disable Naming/AccessorMethodName
    _cache_main_body_text if cached_main_body_text_unfolded.nil?
    normalize_percent_encoded_masks(cached_main_body_text_unfolded)
  end

  # Returns body text from main text part of email, converted to UTF-8
  # TODO: This could be a private method – it is only called by IncomingMessage
  # and is directly tested.
  def get_main_body_text_internal # rubocop:disable Naming/AccessorMethodName
    retried = false

    begin
      parse_raw_email
      main_part = get_main_body_text_part
      _convert_part_body_to_text(main_part)
    rescue FoiAttachment::MissingError
      # occasionally the main body part gets rebuilt while being masked, we
      # should be able to just retry to get the new main body part instance
      # from the db. A part whose file is gone for good stays missing.
      raise if retried

      retried = true
      retry
    end

  rescue FoiAttachment::ErasedError
    ''

  rescue FoiAttachment::MaskingError
    _('[ {{site_name}} note: We were not able to process this message. ]',
      site_name: site_name)
  end

  # fetches the raw email and extracts text without applying masks nor
  # censor rules.
  def main_body_text_uncensored_for_indexing
    parse_raw_email
    main_part = get_main_body_text_part
    AttachmentToText.
      from_part(main_part, main_part.unmasked_body).
      to_text.
      squeeze(' ')
  rescue FoiAttachment::MissingError,
         FoiAttachment::ErasedError,
         RawEmail::Erasable::ErasedError
    # TODO: is there still some content we can index?
    ''
  rescue ActiveStorage::FileNotFoundError
    puts("File not found for #{self.class.name} #{id}")
    ''
  end

  # Returns part which contains main body text, or nil if there isn't one,
  # from a set of foi_attachments. If the leaves parameter is empty or not
  # supplied, uses its own foi_attachments.
  def get_main_body_text_part(leaves = [])
    leaves = foi_attachments if leaves.empty?

    # Find first part which is text/plain or text/html
    # (We have to include HTML, as increasingly there are mail clients that
    # include no text alternative for the main part, and we don't want to
    # instead use the first text attachment
    # e.g. http://www.whatdotheyknow.com/request/list_of_public_authorties)
    leaves.each do |p|
      if (p.content_type == 'text/plain') || (p.content_type == 'text/html')
        return p
      end
    end

    # Otherwise first part which is any sort of text
    leaves.each do |p|
      return p if p.content_type.match(/^text/)
    end

    # ... or if none, consider first part
    p = leaves[0]
    # if it is a known type then don't use it, return no body (nil)
    if !p.nil? && AlaveteliFileTypes.mimetype_to_extension(p.content_type)
      # this is guess of case where there are only attachments, no body text eg:
      # http://www.whatdotheyknow.com/request/cost_benefit_analysis_for_real_n
      return nil
    end

    # otherwise return it assuming it is text (sometimes you get things
    # like binary/octet-stream, or the like, which are really text - TODO: if
    # you find an example, put URL here - perhaps we should be always returning
    # nil in this case)
    p
  end

  # Returns body text as HTML with quotes flattened, and emails removed.
  def get_body_for_html_display(collapse_quoted_sections = true)
    # Find the body text and remove emails for privacy/anti-spam reasons
    text = get_main_body_text_unfolded
    folded_quoted_text = get_main_body_text_folded

    # Remove quoted sections, adding HTML. TODO: The FOLDED_QUOTED_SECTION is
    # a nasty hack so we can escape other HTML before adding the unfold
    # links, without escaping them. Rather than using some proper parser
    # making a tree structure (I don't know of one that is to hand, that
    # works well in this kind of situation, such as with regexps).
    text = folded_quoted_text if collapse_quoted_sections
    # HTML mail is masked before elinks dumps it, so a placeholder inside an
    # href comes back percent-encoded (`[email%20address]`). Decode that form
    # before the help link is inserted. Already-cached messages never get
    # re-dumped, so this has to happen on the way out as well as on the way in.
    text = normalize_percent_encoded_masks(text)
    text = MySociety::Format.simplify_angle_bracketed_urls(text)
    text = CGI.escapeHTML(text)
    text = MySociety::Format.make_clickable(text, contract: 1)

    # add a helpful link to email addresses and mobile numbers removed
    # by apply_masks
    email_pattern = Regexp.escape(_("email address"))
    mobile_pattern = Regexp.escape(_("mobile number"))
    text.gsub!(/\[(#{email_pattern}|#{mobile_pattern})\]/,
               '[<a href="/help/officers#mobiles">\1</a>]')

    if collapse_quoted_sections
      text =
        text.gsub(/(\s*FOLDED_QUOTED_SECTION\s*)+/m, "FOLDED_QUOTED_SECTION")
      text.strip!

      # if there is nothing but quoted stuff, then show the subject
      if text == "FOLDED_QUOTED_SECTION"
        text = "[Subject only] " + CGI.escapeHTML(safe_subject || '') + text
      end

      # and display link for quoted stuff
      link = <<~HTML
      <span class="unfold_link">
        <a href="?unfold=1#incoming-#{id}">#{_('show quoted sections')}</a>
      </span>
      HTML

      text = text.gsub(/FOLDED_QUOTED_SECTION/, "\n\n" + link + "\n\n")
    elsif folded_quoted_text.include?('FOLDED_QUOTED_SECTION')
      link = <<~HTML
      <span class="unfold_link">
        <a href="?#incoming-#{id}">#{_('hide quoted sections')}</a>
      </span>
      HTML

      text = text + "\n\n" + link
    end
    text.strip!

    text = ActionController::Base.helpers.simple_format(text)
    text.html_safe
  end

  # TODO: This could be a private method – it is only called by IncomingMessage
  # and is directly tested.
  def get_body_for_indexing # rubocop:disable Naming/AccessorMethodName
    return '' if Ability.guest.cannot?(:read, get_main_body_text_part)

    get_body_for_quoting
  rescue FoiAttachment::MaskingError, FoiAttachment::MissingError
    ''
  end

  # Returns text of email for using in quoted section when replying
  def get_body_for_quoting # rubocop:disable Naming/AccessorMethodName
    # Get the body text with emails and quoted sections removed
    text = get_main_body_text_folded.dup
    text.gsub!("FOLDED_QUOTED_SECTION", " ")
    text.strip!
    raise "internal error" if text.nil?

    text
  end

  private

  # Internal function to cache two sorts of main body text.
  # Cached as loading raw_email can be quite huge, and need this for just
  # search results
  def _cache_main_body_text
    text = get_main_body_text_internal
    # Strip the uudecode parts from main text
    # - this also effectively does a .dup as well, so text mods don't alter
    # original
    text = text.split(/^begin.+^`\n^end\n/m).join(" ")

    if text.size > 1_000_000 # 1 MB ish
      raise 'main body text more than 1 MB, need to implement clipping like ' \
            'for attachment text, or there is some other MIME decoding ' \
            'problem or similar'
    end

    # apply masks for this message
    unless get_main_body_text_part&.locked?
      text = apply_masks(text, 'text/html', redacted_attribute: :body)
    end

    # Remove existing quoted sections
    folded_quoted_text = remove_lotus_quoting(text, 'FOLDED_QUOTED_SECTION')
    folded_quoted_text =
      IncomingMessage.
      remove_quoted_sections(folded_quoted_text, 'FOLDED_QUOTED_SECTION')

    self.cached_main_body_text_unfolded = text.delete("\0")
    self.cached_main_body_text_folded = folded_quoted_text.delete("\0")
    save!
  end

  # Given a main text part, converts it to text
  def _convert_part_body_to_text(part)
    if part.nil?
      text = "[ Email has no body, please see attachments ]"
    else
      # whatever kind of attachment it is, get the UTF-8 encoded text
      text = part.body_as_text.string

      if part.content_type == 'text/html'
        # e.g. http://www.whatdotheyknow.com/request/35/response/177
        # TODO: This is a bit of a hack as it is calling a
        # convert to text routine.  Could instead call a
        # sanitize HTML one.
        text = AttachmentToText.from_part(part, text).to_text
      end
    end

    # Add an annotation if the text had to be scrubbed
    if part && part.body_as_text.scrubbed?
      text += _("\n\n[ {{site_name}} note: The above text was badly " \
                "encoded, and has had strange characters removed. ]",
                site_name: site_name)
    end
    # Fix DOS style linefeeds to Unix style ones (or other later regexps won't
    # work)
    text = text.gsub(/\r\n/, "\n")

    # Compress extra spaces down to save space, and to stop regular expressions
    # breaking in strange extreme cases. e.g. for
    # http://www.whatdotheyknow.com/request/spending_on_consultants
    text = text.gsub(/ +/, " ")
    normalize_percent_encoded_masks(text)
  end

  # elinks percent-encodes spaces when it prints a URL. Masking an HTML message
  # first turns `person@example.com` inside `mailto:` into `[email address]`,
  # and the dump then stores `[email%20address]`.
  def normalize_percent_encoded_masks(text)
    return text if text.blank?

    [_('email address'), _('mobile number')].each do |phrase|
      ['%2520', '%20'].each do |encoded_space|
        encoded = "[#{phrase.gsub(' ', encoded_space)}]"
        next unless encoded.include?(encoded_space) && text.include?(encoded)

        text = text.gsub(encoded) { "[#{phrase}]" }
      end
    end
    text
  end
end
