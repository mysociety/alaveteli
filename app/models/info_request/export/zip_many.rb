##
# Streams a ZIP file with all incoming/outgoing messages and attachments for
# an arbitrary collection of info requests, along with a CONTENTS.csv
# describing the requests included.
#
class InfoRequest::Export::ZipMany
  include Enumerable

  ZippableFile = Struct.new(:path, :body)

  attr_reader :info_requests, :ability

  delegate :cannot?, to: :ability

  def initialize(info_requests, ability:, filename: nil)
    @info_requests = info_requests
    @ability = ability
    @filename = filename
  end

  def name
    @filename ||=
      "requests-export-#{Time.zone.now.to_formatted_s(:filename)}.zip"
  end

  def files
    to_a
  end

  def to_file(path)
    File.open(path, 'wb') do |file|
      stream { |chunk| file.write(chunk) }
    end
  end

  def stream(&chunks)
    block_writer = ZipTricks::BlockWrite.new(&chunks)

    ZipTricks::Streamer.open(
      block_writer,
      auto_rename_duplicate_filenames: true
    ) do |zip|
      each do |file|
        zip.write_deflated_file(file.path) { |writer| writer << file.body }
      end
    end
  end

  private

  def each(&_block)
    to_enum(:each) unless block_given?

    yield prepare_contents

    info_request_events.each do |event|
      if event.outgoing?
        message = prepare_outgoing_message(event.outgoing_message)
        yield message if message

      elsif event.response?
        message = prepare_incoming_message(event.incoming_message)
        yield message if message

        event.incoming_message.get_attachments_for_display.each do |attachment|
          attachment = prepare_foi_attachment(attachment)
          yield attachment if attachment
        end
      end
    end
  end

  def info_request_events
    InfoRequestEvent.where(info_request: info_requests).
      includes(:info_request, info_request: [:public_body]).
      includes(:outgoing_message).
      includes(:incoming_message, incoming_message: [:foi_attachments])
  end

  def prepare_contents
    csv = InfoRequest::Export::Csv.new(info_requests)
    ZippableFile.new('CONTENTS.csv', csv.to_csv)
  end

  def prepare_outgoing_message(message)
    return if cannot?(:read, message)

    sent_at = message.last_sent_at.to_formatted_s(:filename)
    name = "outgoing_#{message.id}.txt"
    path = [base_path(message.info_request), sent_at, name].join('/')

    ZippableFile.new(path, message.body)
  end

  def prepare_incoming_message(message)
    return if cannot?(:read, message)

    sent_at = message.sent_at.to_formatted_s(:filename)
    name = "incoming_#{message.id}.txt"
    path = [base_path(message.info_request), sent_at, name].join('/')

    ZippableFile.new(path, message.get_main_body_text_unfolded)
  end

  def prepare_foi_attachment(attachment)
    return if cannot?(:read, attachment)

    message = attachment.incoming_message
    sent_at = message.sent_at.to_formatted_s(:filename)

    path = [
      base_path(message.info_request),
      sent_at,
      "attachments-#{message.id}",
      attachment.display_filename
    ].join('/')

    ZippableFile.new(path, attachment_body(attachment))
  end

  # Don't let a single broken attachment abort the whole export
  def attachment_body(attachment)
    attachment.body
  rescue StandardError
    'EXPORT_ERROR'
  end

  def base_path(info_request)
    [info_request.public_body.name, info_request.url_title].join(' - ')
  end
end
