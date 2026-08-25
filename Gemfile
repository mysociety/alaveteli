# Versioning Policy
# =================
#
# In most cases gems should be added with a pessimistic constraint to their
# PATCH level:
#
#    gem 'foo', '~> 1.2.0'
#
# This will install the latest version of the 1.2 series. When 1.3 or 2.0 are
# released, we can assume there may be a breaking change.
#
# If we need to be more specific than this, apply one of the following
# guidelines. Use brief inline comments and commit messages to describe why the
# extra specificity is required. Links to changelogs are very appreciated.
#
# If we need greater than a specific PATCH level, specify that:
#
#    gem 'foo', '~> 1.2.0', '>= 1.2.7'
#
# This will install the latest version of 1.2.x, providing it is 1.2.7 or more.
#
# If there's a version that breaks compatibility (e.g, doesn't support our
# lowest Ruby version) add a compound requirement:
#
#    gem 'foo', '~> 1.2.0', '< 2.0.0'
#
# We tend to keep the rails gem pinned to a specific version for easy reference.
#
# Dependencies of Dependencies
# ============================
#
# Sometimes a gem that we rely on might have a dependency that breaks on update.
# Ideally the problem should be fixed, but failing that, specify a working
# version of the dependency alongside the gem we rely on:
#
#    gem 'foo', '~> 1.2.0'
#      gem 'bar', '< 3.0.0'
#
# Platform Constraints
# ====================
#
# Only use platform constraints that are supported by the lowest version of
# bundler in use, otherwise they won't work. We can't use conditionals like
# `if RUBY_VERSION` because they are specific to the individual developer
# machine.
#
# Gems from GitHub
# ================
#
# Sometimes we need to apply fixes to gems. Generally you'll want to fork the
# code to the mysociety organisation, fix the problem and use that git ref. This
# is a sure-fire way to out of date dependencies, so getting back on the
# upstream release as soon as possible is favourable. Its also better to use
# the ref option rather than branch. For example, if you rebase your bugfix
# branch on upstream/master and force push it, the locked SHA will no longer
# exist on the specified branch. This makes previous versions of Alaveteli
# uninstallable.
#
# Upgrading Gems
# ==============
#
# We use Gemnasium, which alerts us to gem updates.
#
# Most gems will be pessimistically locked at the PATCH level, so you can just
# run `bundle update foo`.
#
#    gem 'foo', '~> 1.2.0'
#
# When a new MINOR or MAJOR release is available, bump the version to the new
# PATCH level and run `bundle update foo`.
#
#    - gem 'foo', '~> 1.2.0'
#    + gem 'foo', '~> 1.3.0'
#
# After running `bundle update foo`, run the specs and read the gem's changelog
# to check for anything that looks like it may impact on our code. All going
# well, the change can be committed. If you find a breakage, either fix our code
# to be compatible with the new version or add a compound requirement less than
# the new version. It is always preferable to upgrade our code.
source 'https://rubygems.org'

git_source(:mysociety) { |repo| "https://github.com/mysociety/#{repo}.git" }

gem 'rails', '~> 8.1.4'

gem 'pg', '~> 1.7.0'

# New gem releases aren't being done. master is newer and supports Rails > 3.0
gem 'addressable', '~> 2.10.0'
gem 'acts_as_versioned', mysociety: 'acts_as_versioned', ref: '13e928b'
gem 'active_model_otp'
gem 'activejob-unique', '~> 0.5.1'
gem 'bcrypt', '~> 3.1.22'
gem 'bootsnap', '~> 1.26.2', require: false
gem 'cancancan', '~> 3.7.1'
gem 'charlock_holmes', '~> 0.7.9'
gem 'compare-xml', '~> 1.0'
gem 'dalli', '~> 5.4.0'
gem 'exception_notification', '~> 5.0.1'
gem 'fancybox-rails', '~> 0.3.0'
gem 'friendly_id', '~> 5.7.0'
gem 'gnuplot', '~> 2.6.0'
gem 'htmlentities', '~> 4.4.2'
gem 'icalendar', '~> 2.14.0'
gem 'image_processing', '~> 2.2'
gem 'mini_magick', '~> 5.4'
gem 'jquery-rails', '~> 4.6.1'
gem 'jquery-ui-rails', '~> 6.0.0'
gem 'json', '~> 2.21.2'
gem 'holidays', '~> 11.8.0'
gem 'iso_country_codes', '~> 0.7.8'
gem 'mail', '~> 2.8.1'
gem 'maxmind-db', '~> 1.5.0'
gem 'marcel', '~> 1.2'
gem 'nokogiri', '~> 1.19.4'
gem 'open4', '~> 1.3.0'
gem 'puma', '~> 8.1.3'
gem 'rack', '~> 2.2.26'
gem 'rack-utf8_sanitizer', '~> 1.11.1'
gem 'recaptcha', '~> 5.21.2', require: 'recaptcha/rails'
gem 'matrix', '~> 0.4.3'
gem 'net-protocol', '~> 0.1.3'
gem 'redcarpet', '~> 3.6.1'
gem 'redis', '~> 4.8.1'
gem 'rolify', '~> 6.0.1'
gem 'rqrcode', '~> 3.2.0'
gem 'ruby-msg', '~> 1.5.0', mysociety: 'ruby-msg', branch: 'ascii-encoding'
gem 'rubyzip', '~> 3.7.0'
gem 'ruby-progressbar', '~> 1.13'
gem 'secure_headers', '~> 7.3.0'
gem 'sidekiq', '~> 6.5.12'
gem 'sidekiq-limit_fetch', '~> 4.4.1'
gem 'strip_attributes', mysociety: 'strip_attributes', branch: 'globalize3-rails8'
gem 'stripe', '~> 13.5.2'
gem 'syslog_protocol', '~> 0.9.0'
gem 'vpim', '~> 24.2.20'
gem 'will_paginate', '~> 4.0.1'
gem 'wilson_score', '~> 0.1.0'
gem 'xapian-full-alaveteli', '~> 1.4.31.1'
gem 'xml-simple', '~> 1.1.9', require: 'xmlsimple'
gem 'zip_tricks', '~> 5.6.0'

# Gems that are part of Ruby's standard library but need version constraints as
# they are required by other Gem dependencies
gem 'benchmark', '~> 0.5.0'
gem 'csv', '~> 3.3.7'
gem 'drb', '~> 2.2.3'
gem 'ostruct', '~> 0.6.3'
gem 'pstore', '~> 0.3.0'
gem 'rdoc', '~> 8.1.0'
gem 'uri', '~> 1.1.2'

# Gems only used by the research export task
gem 'gender_detector', '~> 2.1.0'

# Gems related to internationalisation
gem 'i18n', '~> 1.15.2'
gem 'rails-i18n', '~> 8.1.0'
gem 'gettext_i18n_rails', '~> 2.3.0'
  gem 'fast_gettext', '~> 4.3.0'
gem 'gettext', '~> 3.5.2'
gem 'globalize', '~> 7.1.3'
gem 'locale', '~> 2.1.5'
gem 'unicode', '~> 0.4.4'
gem 'unidecoder', '~> 1.1.0'
gem 'money', '~> 7.1.1'

# mime-types 3.0.0 requires Ruby 2.0.0, and _something_ is trying to update it
gem 'mime-types', '< 4.0.0', require: false

# Assets
gem 'bootstrap-sass', '~> 2.3.2.2', require: 'bootstrap-sass/engine'
gem 'dartsass-sprockets', '~> 3.2.1'
gem 'sprockets', '~> 3.7.5'
# Modern Assets
gem 'importmap-rails', '~> 2.2.3'
gem 'stimulus-rails', '~> 1.3.4'
gem 'turbo-rails', '~> 2.0.23'

# Feature flags
gem 'alaveteli_features', path: 'gems/alaveteli_features'

# Storage backends
gem 'aws-sdk-s3', require: false
gem 'google-cloud-storage', '~> 1.62', require: false

# Storage content analyzers
gem 'excel_analyzer', path: 'gems/excel_analyzer', require: false

# AI insights
gem "ollama-ai", "~> 1.3.0"

group :test do
  gem 'fivemat', '~> 1.3.7'
  gem 'webmock', '~> 3.42.0'
  gem 'simplecov', '~> 1.3.2'
  gem 'simplecov-lcov', '~> 0.9.0'
  gem 'capybara', '~> 3.40.0'
  gem 'stripe-ruby-mock', '~> 5.0.0'
  gem 'rails-controller-testing'
end

group :test, :development do
  gem 'bullet', '~> 8.3.1'
  gem 'factory_bot_rails', '~> 6.5.1'
  gem 'rspec-activemodel-mocks', '~> 1.3.0'
  gem 'rspec-rails', '~> 8.1.0'
  gem 'pry', '~> 0.16.1'
end

group :development do
  gem 'annotaterb', '~> 4.26.0'
  gem 'launchy', '< 3.2.0'
  gem 'web-console', '>= 3.3.0'
  gem 'rubocop', '~> 1.93.0', require: false
  gem 'rubocop-performance', require: false
  gem 'rubocop-rails', require: false
end
