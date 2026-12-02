# Be sure to restart your server when you modify this file.

# Version of your assets, change this if you want to expire all your assets.
Rails.application.config.assets.version = "1.0"

# Add additional assets to the asset load path.
# Rails.application.config.assets.paths << Emoji.images_path

Rails.application.config.assets.precompile += %w(manifest.js)

# Bootstrap and Foundation still use `@import`, which Dart Sass deprecated. We
# can't fix those, so only warn about our own stylesheets.
Rails.application.config.sass.quiet_deps = true
