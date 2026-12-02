# Be sure to restart your server when you modify this file.

# Version of your assets, change this if you want to expire all your assets.
Rails.application.config.assets.version = "1.0"

# Add additional assets to the asset load path.
# Rails.application.config.assets.paths << Emoji.images_path

Rails.application.config.assets.precompile += %w(manifest.js)

# Bootstrap and Foundation still use `@import`, which Dart Sass deprecated. We
# can't fix those, so only warn about our own stylesheets.
Rails.application.config.sass.quiet_deps = true

# Themes add Procs to the precompile list and override core assets by
# shadowing them on the asset path. Sprockets 4 supports neither, so resolve
# the list to logical paths once the themes have been loaded.
Rails.application.config.after_initialize do
  assets = Rails.application.config.assets
  assets.precompile = AssetPrecompileList.new(
    assets.paths, assets.precompile
  ).to_a
end
