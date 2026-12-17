# == Schema Information
#
# Table name: foi_attachments
#
#  id                    :integer          not null, primary key
#  content_type          :text
#  filename              :text
#  charset               :text
#  display_size          :text
#  url_part_number       :integer
#  within_rfc822_subject :text
#  incoming_message_id   :integer
#  hexdigest             :string(32)
#  created_at            :datetime
#  updated_at            :datetime
#  prominence            :string           default("normal")
#  prominence_reason     :text
#  masked_at             :datetime
#  locked                :boolean          default(FALSE)
#  replaced_at           :datetime
#  replaced_reason       :string
#  erased_at             :datetime
#  masking_failed_at     :datetime
#

# models/foi_attachment.rb:
# An attachment to an email (IncomingMessage)
#
# Copyright (c) 2007 UK Citizens Online Democracy. All rights reserved.
# Email: hello@mysociety.org; WWW: http://www.mysociety.org/
# This is the type which is used to send data about attachments to the view

require 'digest'

class FoiAttachment < ApplicationRecord
  include Rails.application.routes.url_helpers
  include LinkToHelper

  include MessageProminence

  include ContentType
  include Erasable
  include Eventable
  include Lockable
  include Maskable
  include Redactable
  include Replaceable

  MissingError = Class.new(StandardError)
  MaskingError = Class.new(StandardError)

  belongs_to :incoming_message, inverse_of: :foi_attachments, optional: true
  has_one :raw_email, through: :incoming_message, source: :raw_email
  has_one :info_request, through: :incoming_message, source: :info_request
  has_one :user, through: :info_request

  has_one_attached :file, service: :attachments
  # Searchable needs to be included after has_one_attached :file so that
  # the reindex after_commit hook runs after the file blob has been uploaded
  include Searchable

  validates_presence_of :filename
  validates_presence_of :display_size

  before_validation :ensure_filename!, only: [:filename]
  before_destroy :delete_cached_file!

  scope :binary, -> { where.not(content_type: AlaveteliTextMasker::TextMask) }

  delegate :expire, to: :info_request
  delegate :metadata, to: :file_blob, allow_nil: true

  admin_columns exclude: %i[url_part_number within_rfc822_subject hexdigest],
                include: %i[redacted_filename display_filename metadata]

  searchable(
    index: {
      ".body_for_indexing": "A"
    },
    admin_index: {
      "filename": "A",
      ".unredacted_diff_for_admin_indexing": "A",
      "prominence_reason": "A",
      "replaced_reason": "A"
    },
    root: :info_request
  )

  def is_indexable?
    # skip indexing until the attachment has been cached,
    # otherwise we get into infinite loops.
    # likewise, indexing attachments with masking failures is bound
    # to give trouble
    return false if masking_failed_at.present?

    return false if erased?

    # this is a bit of a belts and braces approach with the ordering of
    # after_commit hooks above, but cannot hurt
    return false unless file_blob && file_blob.service.exist?(file_blob.key)

    # the main body is indexed with the incoming_message,
    # avoid double indexing
    !main_body_part? && file.attached? && masked_at.present?
  end

  # Get the text content of the attachment. As this is expensive,
  # take shortcuts for files we can't process at the moment.
  # This is assuming that we don't do OCR, review this method when
  # this happens.
  def body_for_indexing
    if [
      'application/x-empty',
      'image/bmp',
      'image/gif',
      'image/jpeg',
      'image/png',
      'image/tiff',
      'image/webp',
      'image/x-png',
      'message/disposition-notification',
      'video/x-flv'
    ].include?(content_type)
      return ''
    end

    body_to_text
  rescue FoiAttachment::Erasable::ErasedError
    ''
  end

  BODY_MAX_TRIES = 3
  BODY_MAX_DELAY = 5

  def delete_cached_file!
    @cached_body = nil
    file.purge_later if file.attached?
  end

  def unredacted_content_for_indexing
    AttachmentToText.
      from_string(unmasked_body_for_indexing, content_type: content_type).
      to_text
  rescue RawEmail::Erasable::ErasedError,
         FoiAttachment::Erasable::ErasedError,
         MailHandler::MismatchedAttachmentHexdigest
    ''
  end

  def unredacted_diff_for_admin_indexing
    # Nothing was masked, so skip extracting the text again as it can be slow
    return '' if unmasked_body_for_indexing.b == body.b

    diff_unredacted_and_redacted_content(
      unredacted_content_for_indexing,
      body_for_indexing
    )
  rescue RawEmail::Erasable::ErasedError,
         FoiAttachment::Erasable::ErasedError,
         MailHandler::MismatchedAttachmentHexdigest
    ''
  end

  def body=(d)
    self.hexdigest ||= Digest::MD5.hexdigest(d)

    ensure_filename!
    if file.attached?
      file_blob.upload(StringIO.new(d.to_s), identify: false)
      file_blob.save

    else
      file.attach(
        io: StringIO.new(d.to_s),
        filename: filename,
        content_type: content_type
      )
    end

    @cached_body = d.force_encoding("ASCII-8BIT")
    update_display_size!
  end

  def body
    return @cached_body if @cached_body

    ensure_not_erased!

    begin
      return file.download if locked? || masked?
    rescue ActiveStorage::FileNotFoundError => ex
      # file isn't in storage and has gone missing, rescue to allow the masking
      # job to run and rebuild the stored file or even the whole attachment.
      raise ex if locked? || erased?
    end

    if masking_failed?
      raise MaskingError, "masking previously failed (ID=#{id})"
    end

    if persisted?
      FoiAttachment::MaskJob.unlock!(self)
      FoiAttachment::MaskJob.perform_now(self)
      return body_after_masking unless destroyed?
    end

    load_attachment_from_incoming_message!.body if destroyed?
  end

  # body as UTF-8 text, with scrubbing of invalid chars if needed
  def body_as_text
    ensure_not_erased!
    convert_string_to_utf8(body, 'UTF-8')
  end

  # for text types, the scrubbed UTF-8 text. For all other types, the
  # raw binary
  def default_body
    ensure_not_erased!
    text_type? ? body_as_text.string : body
  end

  # return the body as it is in the raw email, unmasked without censor rules
  # applied
  def unmasked_body
    ensure_not_erased!
    mail_attributes[:body]
  end

  def main_body_part?
    self == incoming_message.get_main_body_text_part
  end

  def is_probably_interesting_attachment?
    # exclude tiny docs, such as images from email signatures, etc
    # Keep other doc types as they can contain useful information even
    # in very small files
    if ((filesize < 15 * 1024) &&
        ['image/jpeg', 'image/png', 'image/gif'].include?(content_type)) ||
        # use a higher limit for bmp files
        ((filesize < 50 * 1024)&& ['image/bmp'] .include?(content_type))
      return false
    end

    # exclude some file types which are probably never useful to expose
    # such as email headers, and contact details
    return false if [
      'application/x-empty',
      'message/delivery-status',
      'message/disposition-notification',
      'text/rfc822-headers',
      'text/vcard',
      'text/x-vcard'
    ].include?(content_type)

    # exclude mail attachment in emails, which is the "message",
    if main_body_part?
      return false
    end

    # exclude attachments in error messages as they should not be interesting
    return false if incoming_message.error_message?

    # exclude docs from autoreplies and error messages
    if incoming_message.has_tag?("message:accuse_reception")
      return false
    end

    # everything else is probably interesting
    true
  end

  # return attachment size in bytes
  def filesize
    body.size
  end

  # Returns HTML, of extra comment to put by attachment
  def extra_note
    return unless content_type == 'message/delivery-status'

    dsn = DeliveryStatusNotification.new(body)
    return unless dsn.status && dsn.message

    "DSN: #{dsn.status} #{dsn.message}"
  end

  # Called by controller so old filenames still work
  def old_display_filename
    filename = self.filename

    # Convert weird spaces (e.g. \n) to normal ones
    filename = filename.gsub(/\s/, " ")
    # Remove slashes, they mess with URLs
    filename.gsub(/\//, "-")
  end

  def redacted_filename
    return replaced_filename if replaced_filename.present?
    return filename unless info_request
    return filename if locked? && !locking?

    # FIXME: We should use `apply_masks` to use the full masking pipeline, but
    # this may break some attachment URLs.
    info_request.apply_censor_rules_to_text(
      filename, redactable: self, redacted_attribute: :filename
    )
  end

  # TODO: changing this will break existing URLs, so have a care - maybe
  # make another old_display_filename see above
  def display_filename
    # Sometimes filenames have e.g. %20 in - no point butchering that
    # (without unescaping it, this would remove the % and leave 20s in there)
    filename = CGI.unescape(redacted_filename)
    # Remove weird spaces
    filename = filename.gsub(/\s+/, " ")
    # Remove non-alphabetic characters
    filename = filename.gsub(/[^A-Za-z0-9.]/, " ")
    # Remove spaces near dots
    filename = filename.gsub(/\s*\.\s*/, ".")
    # Compress adjacent spaces down to a single one
    filename = filename.gsub(/\s+/, " ")
    # Strip leading/trailing whitespace
    filename.strip
  end

  def ensure_filename!
    if filename.blank?
      calc_ext = AlaveteliFileTypes.mimetype_to_extension(content_type)
      calc_ext = "bin" unless calc_ext
      if !within_rfc822_subject.nil?
        computed = within_rfc822_subject + "." + calc_ext
      else
        computed = "attachment." + calc_ext
      end
      self.filename = computed
    end
  end

  def filename=(filename)
    filename.try(:delete!, "\0")
    calc_ext = AlaveteliFileTypes.mimetype_to_extension(content_type)
    # Put right extension on if missing
    if !filename.nil? && !filename.match(/\.#{calc_ext}$/) && calc_ext
      computed = filename + "." + calc_ext
    else
      computed = filename
    end
    write_attribute('filename', computed)
  end

  # Size to show next to the download link for the attachment
  def update_display_size!
    s = body.size

    if s > 1024 * 1024
      self.display_size = format("%.1f", s.to_f / 1024 / 1024) + 'M'
    else
      self.display_size = (s / 1024).to_s + 'K'
    end
  end

  # Whether this type has a "View as HTML"
  def html_viewer?
    return false if erased?

    AttachmentToHTML.extractable?(self)
  end

  # For "View as HTML" of attachment
  def body_to_html(**kwargs)
    ensure_not_erased!
    AttachmentToHTML.to_html(self, **kwargs)
  end

  def body_to_text
    ensure_not_erased!
    AttachmentToText.new(self).to_text
  end

  def cached_urls
    [
      request_path(info_request)
    ]
  end

  def load_attachment_from_incoming_message
    IncomingMessage.get_attachment_by_url_part_number_and_filename!(
      incoming_message.get_attachments_for_display,
      url_part_number,
      display_filename
    )
  end

  def storage_key
    file.blob.key if file&.attached?
  end

  private

  # Unlike unmasked_body, this doesn't recover an attachment missing from the
  # raw email, as that saves a new hexdigest and so triggers a reindex from
  # within a reindex.
  def unmasked_body_for_indexing
    ensure_not_erased!
    mail_attributes(recover: false)[:body]
  end

  def mail_attributes(recover: true)
    raw_email_ensure_not_erased!

    MailHandler.attachment_attributes_for_hexdigest(
      raw_email.mail,
      hexdigest: hexdigest
    )

  rescue MailHandler::MismatchedAttachmentHexdigest
    raise unless recover

    begin
      attributes = MailHandler.attempt_to_find_original_attachment_attributes(
        raw_email.mail,
        body: file.download
      ) if file.attached?

    rescue ActiveStorage::FileNotFoundError
      raise MissingError, "attachment missing from storage (ID=#{id})"
    end

    unless attributes
      raise MissingError, "attachment missing in raw email (ID=#{id})"
    end

    update(hexdigest: attributes[:hexdigest])
    attributes
  end

  def load_attachment_from_incoming_message!
    attachment = load_attachment_from_incoming_message
    return attachment if attachment

    raise MissingError, "attachment couldn't be reloaded using " \
      "url_part_number and display_filename attributes"
  end

  def body_after_masking
    return @cached_body if @cached_body

    if masking_failed?
      raise MaskingError, "masking previously failed (ID=#{id})"
    end

    return file.download if masked? && file_blob.service.exist?(file_blob.key)

    raise MissingError, "attachment still missing after masking (ID=#{id})"
  end
end
