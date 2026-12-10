##
# Controller which manages Alaveteli Professional info request batch data
# downloads.
#
class AlaveteliPro::BatchDownloadsController < AlaveteliPro::BaseController
  include ActionController::Live

  skip_before_action :html_response
  skip_before_action :pro_user_authenticated?
  before_action :user_authenticated?

  def show
    authorize! :download, info_request_batch

    respond_to do |format|
      format.zip { download_zip }
      format.csv { download_csv }
    end
  end

  private

  def user_authenticated?
    return if authenticated?

    ask_to_login(
      web: _('To download batch requests'),
      email: _('Then you can download batch requests')
    )
  end

  def info_request_batch
    @info_request_batch ||= InfoRequestBatch.
      find(params[:info_request_batch_id])
  end

  def download_zip
    zip = InfoRequest::Export::ZipMany.new(
      info_request_batch.info_requests,
      ability: current_ability,
      filename: zip_filename
    )

    send_file_headers!(
      type: 'application/zip',
      disposition: 'attachment',
      filename: zip.name
    )
    response.headers['Last-Modified'] = Time.zone.now.httpdate.to_s
    response.headers['X-Accel-Buffering'] = 'no'

    zip.stream do |chunk|
      response.stream.write(chunk)
    end
  ensure
    response.stream.close
  end

  def download_csv
    csv = InfoRequest::Export::Csv.new(info_request_batch.info_requests)
    send_data csv.to_csv, filename: csv_filename, type: 'text/csv'
  end

  def zip_filename
    helpers.generate_download_filename(
      resource: 'batch',
      id: info_request_batch.id,
      title: info_request_batch.title,
      type: 'export',
      ext: 'zip'
    )
  end

  def csv_filename
    helpers.generate_download_filename(
      resource: 'batch',
      id: info_request_batch.id,
      title: info_request_batch.title,
      type: 'dashboard',
      ext: 'csv'
    )
  end
end
