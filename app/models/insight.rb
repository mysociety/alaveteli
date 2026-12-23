# == Schema Information
#
# Table name: insights
#
#  id              :bigint           not null, primary key
#  info_request_id :bigint
#  subject_type    :string           not null
#  subject_id      :bigint           not null
#  kind            :string           not null
#  input_digest    :string           not null
#  output          :jsonb
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#

##
# The structured result of one kind of Insights service analysis of a message.
# There is one Insight for each message and kind. It is made again when the
# input for the message changes, e.g. after a new censor rule.
#
class Insight < ApplicationRecord
  KINDS = %w[automatic_response_detection].freeze

  # The Insights service refuses longer text
  MAX_BODY_LENGTH = 100_000

  admin_columns exclude: [:output]

  belongs_to :info_request
  belongs_to :subject, polymorphic: true

  validates :kind, inclusion: { in: KINDS },
                   uniqueness: { scope: [:subject_type, :subject_id] }
  validates :input_digest, presence: true

  def self.public?(subject)
    subject.is_public? &&
      subject.info_request.prominence(decorate: true).is_public?
  end

  def produce
    return unless self.class.public?(subject)

    payload = input
    return if payload[:body].blank?

    digest = Digest::SHA256.hexdigest(payload.to_json)
    return if input_digest == digest

    update!(
      info_request: subject.info_request,
      input_digest: digest,
      output: InsightsService.new.call(kind, **payload)
    )
  end

  private

  def input
    case kind
    when 'automatic_response_detection'
      body = subject.get_body_for_indexing[0, MAX_BODY_LENGTH]
      { body: body, fast: false }
    end
  end
end
