##
# Rails lets anyone upload files directly, so a visitor could write any file
# to storage. No form uses direct uploads now, so allow only admins.
#
module ActiveStorage::AdminDirectUploads
  extend ActiveSupport::Concern

  included do
    before_action :require_admin_session
  end

  private

  def require_admin_session
    head :forbidden unless AdminSession.new(session).valid?
  end
end

Rails.application.config.to_prepare do
  ActiveStorage::DirectUploadsController.include(
    ActiveStorage::AdminDirectUploads
  )
end
