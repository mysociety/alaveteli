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
FactoryBot.define do
  factory :insight do
    info_request
    subject { association :incoming_message, info_request: info_request }
    kind { :automatic_response_detection }
    input_digest { 'digest' }
  end
end
