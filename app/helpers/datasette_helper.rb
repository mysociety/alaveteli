# Helpers for Datasette integration
module DatasetteHelper
  include InfoRequestHelper

  mattr_accessor :datasette_url, default: 'https://lite.datasette.io/'

  def explore_in_datasette(attachment)
    return unless explorable_in_datasette?(attachment)

    datasette_attachment_url =
      add_query_params_to_url(datasette_url, csv: attachment_url(attachment))

    link_to _('Explore in Datasette'), datasette_attachment_url
  end

  private

  def explorable_in_datasette?(attachment)
    return false unless attachment.visibility.public?
    return false unless attachment.content_type == 'text/csv'

    true
  end
end
