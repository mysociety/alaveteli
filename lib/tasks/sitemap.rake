namespace :sitemap do
  desc 'Generate the XML sitemap files which tell search engines what to index'
  task generate: :environment do
    if Sitemap.enabled?
      Sitemap.generate!
    else
      $stderr.puts 'Sitemap.enabled is false. Not generating a sitemap.'
    end
  end
end
