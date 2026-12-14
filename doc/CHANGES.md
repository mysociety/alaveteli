# develop

## Highlighted Features

* Add admin Insights button to detect automatic response (Graeme Porteous)
* Handle array return value for auto-submitted mail header (gfrmin)
* Restore logging of :email parameters (Gareth Rees)
* Edit the prominence of requests and messages in their own admin forms
  (Laurent Savaete, Graeme Porteous)
* Simplify admin request hiding into one part of the UI (Graeme Porteous)
* Upgrade jQuery from 1.12.4 to 3.7.1 (Graeme Porteous)
* Fix missing or old photos after changing profile photos (Graeme Porteous)
* Fix Jcrop init race so the initial selection appears on the profile photo
  crop page (Charlie Tonneslan)
* Fix email change confirmation which wasn't bound to confirmed target address
* Remove change password pretoken (Gareth Rees, Graeme Porteous)
* Fix user emails sent in the wrong locale (Graeme Porteous)
* Fix timeout on raw emails that landed in holding pen (Laurent Savaete, Graeme
  Porteous)
* Publish an XML sitemap, so search engines can index the requests and
  authorities they cannot reach by following links (Ben Fairless)
* Fix "Revert back to admin" after "Log in as" (Laurent Savaete, Graeme
  Porteous)
* Make flash messages render only plain text or partials (Graeme Porteous)
* Prevent insecure short or public secret key base values (Graeme Porteous)
* Wrap various request or message modifying methods in database transactions
  (Laurent Savaete)
* Add support for Ruby 4.0 (Graeme Porteous)
* Bump bundler to 4.0.20 (Graeme Porteous)
* Update Sidekiq to 8, which now needs Redis 7 (Graeme Porteous)
* Stop track alerts reloading users who can't be emailed (Graeme Porteous)
* Remove various n+1 database queries (Laurent Savaete)
* Fix Pro request form losing drafts and missing validation (Graeme Porteous)
* Set a canonical URL for attachments so search engines index the URL without
  query params (Gareth Rees)
* Reject Stripe webhooks when `STRIPE_WEBHOOK_SECRET` is blank (Gareth Rees)
* Fix user wall by reading events from the database (Graeme Porteous)
* Make it obvious that proposed email address is the same as the current one
  (Laurent Savaete)
* Fix erasure of pro users with a Stripe customer (Graeme Porteous)
* Fix orphaned search documents when mail server logs are loaded again
  (Graeme Porteous)
* Fix mail server logs loading again every hour when unchanged (Graeme Porteous)
* Fix slow request listings with date filters, and stop counting above the
  results limit (Graeme Porteous)
* Fix hidden comments, and content on hidden messages or requests, showing in
  public search (Graeme Porteous)
* Ability to edit and filter by citation type in admin list (Gareth Rees)
* Stop search engines indexing user profile pages (Gareth Rees)
* Add canonical URLs to pages that can be reached with various URL params, so
  that search engines consolidate duplicate pages (Gareth Rees)
* Remove utm params from similar request list (Gareth Rees)
* Add button to revert status of requests marked for admin attention (Laurent
  Savaete)
* Switch locale by submitting a form rather than following a link to stop
  crawlers requesting every page in every locale (Gareth Rees)
* Stop the `locale` param and locale path prefixes switching locale (Gareth
  Rees)
* Remove the similar requests page (Gareth Rees)
* Stop robots.txt blocking authorities whose name begins with "tor", such as
  Torfaen and Torbay (Ben Fairless)
* Render robots.txt from a template, so deployments and themes can customise
  it without forking the file (Ben Fairless)
* Disallow crawling of the remaining expensive request, search and typeahead
  paths, and drop robots.txt rules that match no URL (Ben Fairless)
* Add rake tasks to build the PostgreSQL search index using a chunk per process
  resuming where an interrupted run stopped (Graeme Porteous)
* Fix errors and slow searches caused by invalid page sizes (Graeme Porteous)
* Fix search and request excerpts missing public attachments (Graeme Porteous)
* Add trigram index on public bodies and users to back exact search (Laurent
  Savaete)
* Update request listings to work via the request itself; filtering by status,
  date and tag in the database rather than the search index (Graeme Porteous)
* Add button to reset attachment prominence (Laurent Savaete)
* Update PostgreSQL search documents in a background job (Graeme Porteous)
* Add ability to erase an IncomingMessage (Laurent Savaete)
* Add prominence check to public search indexing (Graeme Porteous)
* Several accessibility improvements (Lucas Cumsille Montesinos)
* Add ability to erase an outgoing message (Laurent Savaete)
* Track when CensorRules actually redact content from Redactable records (Gareth
  Rees)
* Fix an endless loop if there is issues masking attachment (Graeme Porteous)
* Store the top-level record on each search document (Graeme Porteous)
* Improved error handing on Pro card payment form (Graeme Porteous)
* Drop the exact tag matches list from the authority admin (Graeme Porteous)
* Drop the mass tagging tools from the authority admin (Graeme Porteous)
* Speed up determination of applicable censor rules and guarantee order of
  application (Laurent Savaete)
* Enqueue jobs once their transaction has committed, adopting the Rails 8.2
  default early (Graeme Porteous)
* Exclude `foi_no` bodies from Batch (Gareth Rees)
* Allow admins to download zips of batch requests, and only show batch download
  links to users who can use them (Ben Fairless)
* Allow admins to hide a request without notifying the user (Laurent Savaete)
* Show public body change history while editing it (Laurent Savaete)
* Warn users that their latest request may not be listed yet (Laurent Savaete)
* Cache recent request events on the front page for 10 minutes (Chris Mytton)
* Cache total requests count on the front page for 1 hour (Chris Mytton)
* Add a nicer tagging widget for admin users (Laurent Savaete)
* Safely recover from attachment masking timeouts (Graeme Porteous)
* Add PostgreSQL full-text search indexing, initially enabled for users only
  (Laurent Savaete, Graeme Porteous)
* Fix reCAPTCHA blocked by Content Security Policy (Graeme Porteous)
* Recognise macro-enabled Office files (Graeme Porteous)
* Preserve attachment filenames supplied only in the Content-Type name
  parameter (Graeme Porteous)
* Fix duplicate attachments from concurrent incoming message masking (Laurent
  Savaete, Graeme Porteous)
* Move admin attachment erasure into background job (Graeme Porteous)
* Add Search module providing a backend-agnostic search interface, decoupling
  controllers, models and mailers from Xapian (Graeme Porteous)
* Fix blank responses caused by deeply nested emails (Graeme Porteous)
* Remove user name from account confirmation email to guard against spam
  reputation issues (Gareth Rees)
* Remove 720p and 1080p from default spam terms, as these are too generic and
  can easily be used in legitimate requests (Gareth Rees)
* Improve search indexing of Microsoft Office, Open Office, RTF and CSV
  attachments (Gareth Rees)
* Fix indexing of multiple filetype values (Gareth Rees)
* Add explicit Referrer-Policy header (Graeme Porteous)
* Use Regexp rule when anonymising users to catch common name variants (Gareth
  Rees)
* Remove "Previously known as" from profile pages due to performance issues
  (Gareth Rees)
* Only allow Citations to be added for external URLs (Gareth Rees)
* Allow censor rules to ignore diacritics (Gareth Rees)
* Allow censor rules to be case insensitive (Gareth Rees)
* Add Content Security Policy with nonce-based script protection (Graeme
  Porteous)
* Fix missing batch sent flash message after creating a batch (Graeme Porteous)
* Update actions and pages which set "noindex", "nofollow" crawler directives
  (Graeme Porteous)
* Render public body category notes (Gareth Rees)
* Prevent external search indexing of password change form (Gareth Rees)
* Allow customisation of text masks (Gareth Rees)
* Integrate ActionMailbox for better inbound email processing (Graeme Porteous)
* Allow responses to be received from any source (Graeme Porteous)
* Add exception notifications to background job failures (Graeme Porteous)
* Add ability to erase attachments (Graeme Porteous)
* Added Web Share API option on request pages (Lucas Cumsille Montesinos)
* Add prioritisation indication of admin summary todos (Gareth Rees)
* Allow erasure of underlying raw email data (Graeme Porteous, Gareth Rees)
* Fix importing holidays from iCal feed (Gareth Rees)
* Ability to search users by tag in admin interface (Gareth Rees)
* Add ATI Network Impacts Showcase (Lucas Cumsille Montesinos, Gareth Rees)
* Improve raw email testing fixtures (Graeme Porteous)
* Add new script to reconcile theme (Graeme Porteous)
* Block various action links via robots.txt (Laurent Savaete)

## Upgrade Notes

* _Required:_ Install the new `sitemap:generate` cron job from
  `config/crontab-example`. The sitemap is built offline and served from the
  `cache/` directory, so without the cron job `/sitemap.xml` will not exist.
  Set `Sitemap.enabled = false` in your theme if you would rather your site
  was not indexed.

* _Required:_ The emergency admin user is removed, with the
  `ADMIN_USERNAME`, `ADMIN_PASSWORD` and `DISABLE_EMERGENCY_USER` settings.
  The `SKIP_ADMIN_AUTH` setting is removed too. Admins must now sign in with
  their own account. Please remove these settings from `config/general.yml`.

  To make an admin, run this in `bin/rails console`:

      User.find_by(email: 'admin@example.com').add_role(:admin)

* _Required:_ Sidekiq 8 needs Redis 7.0 or newer, and it drops the queue
  limits `sidekiq-limit_fetch` used to apply. Replace the `:limits:` block in
  `config/sidekiq.yml` with a capsule, see: `config/sidekiq.yml-example`.

* This release switches the search engine from Xapian to PostgreSQL. Please read
  through [UPGRADING_TO_POSTGRES_SEARCH.md](UPGRADING_TO_POSTGRES_SEARCH.md)
  before starting the upgrade.

* _Required:_ This release now allows responses to be received from any source,
  1. Postfix/Exim `./script/mailin` pipe,
  2. POP poller or
  3. ActionMailbox

  While you can have multiple sources configured we recommend migrating to
  ActionMailbox as the others are deprecated and will be removed in a future
  release.

  See: https://github.com/mysociety/alaveteli/wiki/ActionMailbox-Migration-Guide

* _Required:_ Run the credentials task again to add an ActionMailbox ingress
  password:

      bin/rails config_files:set_credentials

  It prints the ingress password so you can configure it in your MTA (see
  above). Existing values are never changed, and it is safe to run more than
  once. Fresh installs already run this during installation.

  The task changes `config/credentials.yml.enc`, so back it up again with
  `config/master.key` after you run it.

* _Required:_ We've added a check to ensure the `SECRET_KEY_BASE` is secure.
  Alaveteli won't start if it is shorter than 64 characters, or is a value from
  the source code or the documentation. Please check the value in the
  credentials (`bin/rails credentials:edit`), in `SECRET_KEY_BASE` in the
  environment, and in `config/general.yml`.

  To make a new secret, run `bin/rails secret`.

  Setting `SECRET_KEY_BASE` in `config/general.yml` is deprecated and will be
  removed in a future release. The secret is now read from the encrypted
  credentials (`config/credentials.yml.enc`).

  When running `bin/rails config_files:set_credentials` (see above) it copies
  your existing `config/general.yml` value into the credentials, so sessions and
  signed/encrypted cookies keep working. If that value is short or public, it
  makes a new secret instead.

* _Required:_ Please update your `config/storage.yml` file to include a
  production configuration for `inbound_emails`. See
  `config/storage.yml-example` as an example.

* _Required:_ The locale switcher now submits a form to `PUT /locale` rather
  than linking to `?locale=`. The `@locales` instance variable and the
  `current_path_with_locale` helper have been removed; use the new
  `current_locale` and `switchable_locales` helpers instead. Themes that
  override `general/_locale_switcher.html.erb` must be updated.

  Each available language is now a
  `<button class="available-languages__option">` rather than an `<a>`, and the
  list is wrapped in a `<form class="available-languages-form">`. The buttons
  are styled to look like links by default, but themes that style the locale
  links with element selectors (e.g. `.available-languages a`) must also target
  the new class:

      .locale-list .available-languages a,
      .locale-list .available-languages .available-languages__option {
        ...
      }

* _Optional:_ The `?locale=` param and old style locale path prefixes (e.g.
  `/es/body/x`) no longer switch the locale; they are stripped by redirecting
  to the same page in the current locale. The `current_path_without_locale`
  helper has been removed. Themes that generate links with the locale param
  should remove them and consider an alternative.

* _Optional:_ The new ATI Network Impacts Showcase page can be disabled by
  adding a configuration setting in the theme controller patches:

    Rails.application.config.after_initialize do
      AtiNetworkController.showcase_enabled = false
    end

* _Optional:_ Text masks can now be customised to allow fine tuning of the
  default redactions that Alaveteli applies. Here are some examples of how to
  add, remove or change masks using the new API.

    # THEME/lib/model_patches.rb
    Rails.configuration.to_prepare do
      # Add a new mask specific to your site
      AlaveteliTextMasker.add_mask(:reference_number, pattern: /\d{9} replacement: '[reference number]')

      # Remove a default mask (not recommended!)
      AlaveteliTextMasker.remove_mask(:email_address)

      # Change a default mask
      AlaveteliTextMasker.replace_mask(:mobile_number, pattern: /\d+/, replacement: '[cell number]')

      # Change only a default mask's regexp pattern
      AlaveteliTextMasker.replace_mask(:mobile_number, pattern: /\d+/)

      # Change only a default mask's replacement
      AlaveteliTextMasker.replace_mask(:mobile_number, replacement: '[cell number]')
    end

* _Optional:_ Censor rules can now be made case insensitive. This is disabled by
  default while we beta test it before full release. Before then you can enable
  it by running:

    bin/rails runner "AlaveteliFeatures.backend.enable(:censor_rule_case_sensitive)"

* _Optional:_ Censor rules can now ignore diacritics. This is disabled by
  default while we beta test it before full release. Before then you can enable
  it by running:

    bin/rails runner "AlaveteliFeatures.backend.enable(:censor_rule_ignore_diacritics)"

* _Optional:_ We can now track when censor rules actually redact content. This
  is disabled by default while we test it before full release. Before then you
  can enable it by running:

    # Enable the feature
    bin/rails runner "AlaveteliFeatures.backend.enable(:redaction_tracking)"

    # Run the backfill script
    bin/rails temp:record_censor_rule_redactions

* _Optional:_ Admin Insights now call the new Insights service, based on
  mysociety/llm-management, instead of Ollama. Remove `OLLAMA_URL`, set
  `INSIGHTS_SERVICE_URL`, and set the token in Rails credentials as
  `insights_service.token`. Add the `insights` capsule from
  `config/sidekiq.yml-example`. The migration replaces the old insights
  table, so any existing Insights are lost.

* **Note:** A Content Security Policy (CSP) has been enabled with nonce-based
  script protection. If your theme includes any inline `<script>` tags, replace
  them with Rails helpers that include `nonce: true`:

  For inline scripts, use `javascript_tag` with `nonce: true`:

      <%= javascript_tag nonce: true do %>
        // your JavaScript here
      <% end %>

  For external scripts, use `javascript_include_tag` with `nonce: true`:

      <%= javascript_include_tag "https://example.com/script.js", nonce: true %>

* **Note:** Global censor rules are now applied in descending order of creation. Prior to this release,
  global censor rules were applied in whatever order they were returned by the database. This could lead
  to unpredictable data leaks. The order of application of other censor rules (non-global) is not modified.

* **Note:** `FACEBOOK_USERNAME` and `TWITTER_USERNAME` configuration values are
  deprecated and will be removed after this release.

* **Note:** Themes no longer need to add a Proc to `config.assets.precompile`
  for their own images and fonts. Sprockets 4 ignores Procs, so Alaveteli now
  works the list out itself. The Proc is harmless, but can be removed.

# 0.47.0.0

## Highlighted Features

* Add IPv6 support to the example nginx configs (Graeme Porteous)
* Ask for the password when an account is confirmed, not at signup (Graeme
  Porteous)
* Fix reparsing a message overwriting redacted or replaced attachments
  (Graeme Porteous)
* Fix passwords and other secrets saved in plain text when a form asks the
  user to sign in (Graeme Porteous)
* Fix the JSON link in the page head showing the request query params (Graeme
  Porteous)
* Fix hidden requests showing in the public citations list (Graeme Porteous)
* Fix request ZIP downloads sharing restricted attachments with other users
  (Graeme Porteous)
* Faster application booting with Bootsnap (Graeme Porteous)
* Upgrade to Rails 8.1 (Graeme Porteous)
* Fix text after a tab becoming part of a link (Helen Cross)
* Switch from the unmaintained `activejob-uniqueness` gem to its
  `activejob-unique` fork, which supports Rails 8.1 (Graeme Porteous)
* Only allow markup generated by UnRTF in RTF attachment HTML views (Gareth
  Rees)
* Fix minor security issues with profile photo uploads and purge abandoned
  drafts (Gareth Rees)
* Rate limit sign in and password recovery attempts (Gareth Rees)
* Replace the credentials of an unconfirmed account when it is signed up for
  again (Gareth Rees)
* Clear a user's post redirects after credential change (Gareth Rees)
* Mask subject in fallback for when the main body of an IncomingMessage has no
  text (Gareth Rees)
* Log out admins if their admin role has been removed (Gareth Rees)
* Prevent closed users logging in from secondary authentication routes (Gareth
  Rees)
* Drop support for PostgreSQL 13 (Graeme Porteous)
* Accept a two factor code briefly after it expires (Graeme Porteous)
* Add two factor authentication with an authenticator app, with backup codes,
  rate limits and an option to require it for admins (Chris Mytton)
* Check request prominence when annotating requests (Gareth Rees, Santosh Kumar
  Puppala)
* Fix email change confirmation which wasn't bound to confirmed target address
  (Graeme Porteous)
* Ensure only readable requests can be added to a Project (Gareth Rees)
* Prevent banned users replying through the response upload form (Gareth Rees)
* Replace Mahoro with Marcel for MIME type detection (Graeme Porteous)
* Make confirmation tokens one-time-use (Graeme Porteous)
* Fix account switching via confirmation links (Graeme Porteous)
* Strip ActionText attachments from Project rich text fields (Graeme Porteous)
* Validate profile photo content type before ImageMagick processing
  (Graeme Porteous)
* Restrict visibility of hidden and requester-only requests in projects (Gareth
  Rees, Graeme Porteous)
* Prevent banned Pro subscribers creating requests (Gareth Rees)
* Fix hidden request snippets appearing in embargoed batch lists (Gareth Rees)
* Fix public token bypassing hidden request prominence (Graeme Porteous)
* Fix project membership bypassing hidden request prominence (Graeme Porteous)
* Restore logging of :email parameters (Gareth Rees)
* Add support for Debian 13 "Trixie" (Graeme Porteous)
* Add support for Ubuntu 26.04 LTS "Resolute Raccoon" (Graeme Porteous)
* Add support for Ubuntu 24.04 LTS "Noble Numbat" (Graeme Porteous)
* Dropped support for generating PDF of request correspondence (Graeme Porteous)
* Drop support for Debian 11 "Bullseye" (Graeme Porteous)
* Drop support for Ubuntu 20.04 LTS "Focal Fossa" (Graeme Porteous)
* Drop Capistrano deployment, which no longer worked (Graeme Porteous)
* Drop support for Ruby 3.3 (Graeme Porteous)
* Drop support for Ruby 3.2 (Graeme Porteous)

## Upgrade Notes

* **IMPORTANT! We no longer support PostgreSQL 13**. Please upgrade to at least
  version 14 before upgrading Alaveteli. We recommend version 15, the version
  shipped with Debian Bookworm. PostgreSQL 13 is now out of support upstream.

  **Warning:** PostgreSQL 14 works with this release, as it is the version
  shipped with Ubuntu 22.04 LTS. But it has reached the end of its upstream
  support, and a future release will need version 15 or later. On Ubuntu
  22.04, consider installing version 15 from the PostgreSQL APT repository
  now.

  See: https://www.postgresql.org/download/linux/ubuntu/

  A major version upgrade needs the data moving over, either with `pg_upgrade`
  or by dumping and restoring. Take a backup first and check your site works
  before upgrading Alaveteli.

  See: https://www.postgresql.org/docs/15/upgrading.html

* **IMPORTANT! We no longer support Ruby 3.2 or 3.3**. Please upgrade to Ruby
  3.4 before upgrading Alaveteli.

* _Required:_ Debian 11 "Bullseye" and Ubuntu 20.04 LTS "Focal" no longer get
  security updates and are not supported.

  We recommend Debian 13 "Trixie" or Ubuntu 26.04 LTS "Resolute". Debian 12
  "Bookworm", Ubuntu 22.04 LTS "Jammy" and Ubuntu 24.04 LTS "Noble" are still
  supported.

  On newer OSs you might see the installation script print "Unsupported
  distribution and version combination", and say that it is not adding the
  mySociety repository. You can ignore both messages. Alaveteli supports the
  releases above, and every package in its package lists comes from the Debian
  or Ubuntu archive.

* _Required:_ Install the new `libyaml-dev` package. The installation script
  does this for new installs. On an existing site, run:

      sudo apt-get install libyaml-dev

* _Required:_ This release encrypts sensitive database columns (such as users'
  two factor authentication secret and backup codes) with Active Record
  Encryption, which reads its keys from the Rails credentials. Set the
  credentials up with:

      bin/rails config_files:set_credentials

  This generates `config/master.key` and the credentials if they are missing,
  and adds a set of Active Record Encryption keys if they are not already set.
  Existing values are never changed and it is safe to run more than once.
  Fresh installs already run this during installation.

* _Required:_ Back up `config/master.key` and `config/credentials.yml.enc`.
  These are generated automatically and are not kept in version control.
  `config/master.key` is the private key needed to read the credentials.

  Without `config/master.key` the credentials, and every database column
  encrypted with them, cannot be read, so store both somewhere safe and separate
  from the server.

* _Required:_ Existing two factor authentication secrets are stored in plain
  text until they are encrypted. This applies even if `ENABLE_TWO_FACTOR_AUTH`
  is `false`, because every account gets a secret when it is created. Once you
  are sure you will stay on this release, encrypt them with:

      bin/rails temp:encrypt_user_otp_secret_keys

  **Rolling back to 0.46.8.0 is not supported** once secrets are encrypted. It
  breaks two factor sign in for every user who enrolled with an authenticator
  app on this release, and for every user once the task above has run.

* _Required:_ Cached request ZIP files can include restricted attachments that
  other users could download. Delete them after deploying. Alaveteli makes them
  again when they are next needed. Run this from the Alaveteli root directory:

      rm -rf cache/zips/*

* _Required:_ The signup form no longer asks for a password. Themes that
  override `user/_signup.html.erb` need to drop the `password` and
  `password_confirmation` fields. Confirming an account now asks for the
  password instead.

* _Required:_ Capistrano deployment has been removed, as it no longer worked.
  Remove any `Capfile` and `config/deploy.rb` you rely on, and deploy by
  another method.

* _Optional:_ Request correspondence is no longer converted to PDF, so the
  `wkhtmltopdf` package can be uninstalled.

* _Optional:_ The example nginx configs now listen on IPv6 as well as IPv4.
  Before, a request over IPv6 reached nginx's default site, and showed the
  "Welcome to nginx" page. If your server has an IPv6 address, add these to
  your nginx site config, then reload nginx:

      listen [::]:80;
      listen [::]:443;

  Add `listen [::]:443;` only to the server block that already has
  `listen 443;`.

* _Note:_ The new two factor authentication screens and the "Choose your
  password" page shown when confirming an account are in English only. They
  will be translated in a later translation update release.

* **Note:** Rack 3 requires lower case response header names. Update any
  middleware your theme adds that sets them.

### Changed Templates

The following templates have been changed. Please update overrides in your theme
to match the new templates.

    app/views/admin/projects/index.html.erb
    app/views/admin_general/_admin_navbar.html.erb
    app/views/alaveteli_pro/public_bodies/_search_result.html.erb
    app/views/layouts/default.html.erb
    app/views/one_time_passwords/_help_guide.html.erb
    app/views/one_time_passwords/show.html.erb
    app/views/password_changes/edit.html.erb
    app/views/projects/dataset/show.html.erb
    app/views/public_body/_body_listing_single.html.erb
    app/views/user/_show_user_info.html.erb
    app/views/user/_signup.html.erb

The following templates have been moved. Please move overrides in your theme
to match.

    app/views/user/_update_profile_photo.html.erb ->
      app/views/users/profile_photos/_update_profile_photo.html.erb
    app/views/user/set_crop_profile_photo.html.erb ->
      app/views/users/profile_photos/set_crop_profile_photo.html.erb
    app/views/user/set_draft_profile_photo.html.erb ->
      app/views/users/profile_photos/set_draft_profile_photo.html.erb

# 0.46.8.0

## Highlighted Features

* Fix command injection in the admin holiday feed import, and only fetch
  remote HTTP and HTTPS URLs (Arnaud Jost, Gareth Rees, Graeme Porteous, Helen
  Cross)

# 0.46.7.0

## Highlighted Features

* Prevent token rebinding when it already has a user (Gareth Rees)

# 0.46.6.0

## Highlighted Features

* Prevent token rebinding for non-normal circumstance (Gareth Rees)

# 0.46.5.0

## Highlighted Features

* Check `PostRedirect#circumstance` when changing password (Gareth Rees)
* Added optional quotes section to Pro page. Uses a new CSS class(`alaveteli-quote`) that allows you to set different font-sizes to each quote.

# 0.46.4.0

## Highlighted Features

* Sanitise RTF to HTML conversion (Gareth Rees)

# 0.46.3.0

## Highlighted Features

* Fix visibility check for attachments when downloading a batch request as a zip
  file (Gareth Rees)

# 0.46.2.1

## Highlighted Features

* Use SecureRandom when generating tokens.
* This release includes an update to the commonlib submodule - you
  should be warned about this when running `rails-post-deploy`.

# 0.46.2.0

## Highlighted Features

* Fix censor rules not being applied to attachment filenames in downloads
  (Gareth Rees)

# 0.46.1.2

## Highlighted Features

* Use SecureRandom when generating tokens.
* This release includes an update to the commonlib submodule - you
  should be warned about this when running `rails-post-deploy`.

# 0.46.1.1

## Highlighted Features

* Update Exim message ID matching (Graeme Porteous)

# 0.46.1.0

## Highlighted Features

* Fix request list page caching (Graeme Porteous)
* Update locale cookie handling (Graeme Porteous)

# 0.46.0.3

## Highlighted Features

* Use SecureRandom when generating tokens.
* This release includes an update to the commonlib submodule - you
  should be warned about this when running `rails-post-deploy`.

# 0.46.0.2

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)

# 0.46.0.1

## Highlighted Features

* Bump bundler to 2.7.2 to prevent warnings (Graeme Porteous)

# 0.46.0.0

## Highlighted Features

* Made "Projects" feature available to all Pro users (Graeme Porteous)
* Added batch and project stats to /version.json endpoint (Gareth Rees)
* Add logging of storage keys when destroying and redelivering incoming messages
  (Graeme Porteous)
* Remove PDF to HTML parsing and instead use modern browsers inline PDF viewer
  (Graeme Porteous)
* Added project administration UI (Graeme Porteous)
* Project submission contribution editing (Graeme Porteous)
* Add icons to classification forms (Gareth Rees, Lucas Cumsille Montesinos)
* Store user locale preference in a separate cookie instead of the encrypted
  Rails session cookie to enable Varnish and other caching layers to read it
  (Matthew Somerville, Graeme Porteous)
* Simplify IncomingMessage/RawEmail admin actions so that only relevant actions
  are shown in various admin UI screens (Gareth Rees)
* Confirm unconfirmed users after following a password reset confirmation link
  (Gareth Rees)
* Don't redirect missing HTML conversion attachments to the request page
  (Matthew Somerville, Gareth Rees)
* Add rate limiting to request creation (Gareth Rees)
* Ability to exclude certain domains from creating responses via the web UI
  (Gareth Rees)
* Don't run the spam checker for admin accounts or accounts confirmed as not
  spam on sign in (Gareth Rees)
* Add no crawl meta tags to banned/closed user profile pages (Graeme Porteous)
* Add `UserSpamScorer.spam_email_formats` to test email addresses against
  regular expressions to see if they are spammy or not (Graeme Porteous)
* Add `last_sign_in_at` column to users (Graeme Porteous)
* Render Alaveteli configuration values on admin debug page (Gareth Rees)
* Clarify no sign ins message (Gareth Rees)
* Check user spam scoring on email address change (Graeme Porteous)
* Make requests sortable in the admin interface (Gareth Rees)
* Add classification icons to request lists in admin (Gareth Rees)
* Switch to sending user email change confirmation emails to the old email
  address for increased security verification (Graeme Porteous)
* Allow users to be tagged (Graeme Porteous)
* Update `RESTRICTED_COUNTRIES` configuration option to allow countries to be
  marked as permitted countries. With `BLOCK_RESTRICTED_COUNTRY_IPS` this will
  restrict sign ups and new requests to IP addresses from permitted countries
  (Graeme Porteous)
* Add ability to set individual features to read-only (Graeme Porteous)
* Add tracking of user profile email address changes (Graeme Porteous)
* Update outgoing mail failure handling (Graeme Porteous)
* Track user agents strings associated with User sign ins if configured (Graeme
  Porteous)
* Add ability to define custom spam scoring (Graeme Porteous)
* Improvements to project setup and editing workflow (Graeme Porteous)
* Add admin ability to edit outgoing messages without storing old body content
  (Graeme Porteous)
* Add experimental request insights feature (Graeme Porteous)
* Add user-to-user messaging configuration (Graeme Porteous)
* Add `rel=nofollow` attributes to links in outgoing messages (Graeme Porteous)
* Add task to purge profile content for limited user profiles after six months
  (Graeme Porteous)
* Add task to destroy users deemed unused after two years (Graeme Porteous)
* Limit user profile visibility until user accounts are confirmed active,
  reducing exposure of spam accounts (Graeme Porteous)
* Add `User#status_update_count` counter column (Graeme Porteous)
* Update admin text column rendering (Graeme Porteous)
* Improve visual accessibility and UX (Lucas Cumsille Montesinos)
* Improve /browse page and individual category page UX (Zarino Zappia)
* Add public annotations configuration (Graeme Porteous)
* Add attachment locking and replacement (Graeme Porteous)
* Only send clarification notifications to recent requests (Gareth Rees)
* Improve citation form field width (Gareth Rees)
* Add report link to user profile pages (Gareth Rees)
* Only list users who have made requests in search results (Gareth Rees, Graeme
  Porteous)
* Collect cancellation reasons when Pro users cancel their subscriptions (Graeme
  Porteous)
* Removed `old_unclassified_updated` email (Graeme Porteous)
* Add Pro upsell on the user rate limited page (Graeme Porteous)
* Update Stripe payment description after Pro payments (Graeme Porteous)
* Add additional InfoRequest embargo scopes (Graeme Porteous)

## Upgrade Notes

* _Required:_ There are some database structure updates so remember to run:

      bin/rails db:migrate

* _Required:_ To populate `User#status_update_count`, please run:

      bin/rails temp:populate_user_status_update_count

* _Required:_ The crontab needs to be regenerated to include the new
modifications:
https://alaveteli.org/docs/installing/cron_and_daemons/#generate-crontab

* _Recommended:_ This release limits user indexing to users who've made requests
to prevent users stumbling across spam user profiles via the on-site search.

You can wait for this change to eventually percolate as account records
are updated, or manually update the search index with the following:

    bin/rails runner "User.where(info_requests_count: 0).in_batches.each_record(&:xapian_mark_needs_index)"

Depending on the number of affected records and compute resources, you
may wish to throttle the reindexing by running a similar version of this
in the rails console:

    User.where(info_requests_count: 0).in_batches do |users|
      users.each(&:xapian_mark_needs_index)
      sleep(360) # Throttle the reindexing
    end

* _Note:_ This release introduces an experimental request insights feature that
enables administrators to analyse outgoing requests using a Large Language Model
(LLM) via Ollama integration. Currently, this admin-only feature processes data
in the backend only. To enable this functionality, you'll need to set up Ollama
on your infrastructure and configure the `OLLAMA_URL` environment variable.

### Changed Templates

The following templates have been changed. Please update overrides in your theme
to match the new templates.

    app/views/admin/changelog/index.html.erb
    app/views/admin/citations/edit.html.erb
    app/views/admin/foi_attachments/edit.html.erb
    app/views/admin/info_request_batches/_admin_columns.html.erb
    app/views/admin/tags/_tagging.html.erb
    app/views/admin/users/_sign_in_table.html.erb
    app/views/admin/users/sign_ins/index.html.erb
    app/views/admin_general/_admin_navbar.html.erb
    app/views/admin_general/debug.html.erb
    app/views/admin_incoming_message/_actions.html.erb
    app/views/admin_incoming_message/_admin_columns.html.erb
    app/views/admin_incoming_message/_foi_attachments.html.erb
    app/views/admin_outgoing_message/_admin_columns.html.erb
    app/views/admin_outgoing_message/edit.html.erb
    app/views/admin_raw_email/show.html.erb
    app/views/admin_request/_info_request.html.erb
    app/views/admin_request/_some_requests.html.erb
    app/views/admin_request/index.html.erb
    app/views/admin_request/show.html.erb
    app/views/admin_user/_form.html.erb
    app/views/admin_user/_user_table.html.erb
    app/views/admin_user/index.html.erb
    app/views/admin_user/show.html.erb
    app/views/alaveteli_pro/comments/_note.html.erb
    app/views/alaveteli_pro/comments/_submit.html.erb
    app/views/alaveteli_pro/comments/_suggestions.html.erb
    app/views/alaveteli_pro/info_requests/_after_actions.html.erb
    app/views/alaveteli_pro/pages/marketing_roles/journalists/_marketing_testimonials.html.erb
    app/views/alaveteli_pro/projects/_contributors.html.erb
    app/views/alaveteli_pro/projects/_project.html.erb
    app/views/alaveteli_pro/projects/_resources.html.erb
    app/views/alaveteli_pro/projects/_resources_selected.html.erb
    app/views/alaveteli_pro/projects/_select_key.html.erb
    app/views/alaveteli_pro/projects/edit.html.erb
    app/views/alaveteli_pro/projects/edit_contributors.html.erb
    app/views/alaveteli_pro/projects/edit_contributors.turbo_stream.erb
    app/views/alaveteli_pro/projects/edit_key_set.html.erb
    app/views/alaveteli_pro/projects/edit_key_set.turbo_stream.erb
    app/views/alaveteli_pro/projects/edit_resources.html.erb
    app/views/alaveteli_pro/projects/edit_resources.turbo_stream.erb
    app/views/alaveteli_pro/projects/index.html.erb
    app/views/alaveteli_pro/subscriptions/_cancel_subscription.html.erb
    app/views/attachment_masks/wait.html.erb
    app/views/comments/_comment_form.html.erb
    app/views/comments/_note.html.erb
    app/views/comments/_single_comment.html.erb
    app/views/comments/_single_comment.text.erb
    app/views/comments/_submit.html.erb
    app/views/comments/_suggestions.html.erb
    app/views/comments/new.html.erb
    app/views/comments/preview.html.erb
    app/views/comments/rate_limited.html.erb
    app/views/general/_read_only.html.erb
    app/views/general/_read_only_annotations.html.erb
    app/views/general/_responsive_topnav.html.erb
    app/views/help/_sidebar.html.erb
    app/views/help/_why_they_should_reply_by_email.html.erb
    app/views/help/about.html.erb
    app/views/help/alaveteli.html.erb
    app/views/help/api.html.erb
    app/views/help/contact.html.erb
    app/views/help/credits.html.erb
    app/views/help/officers.html.erb
    app/views/help/privacy.html.erb
    app/views/help/pro.html.erb
    app/views/help/requesting.html.erb
    app/views/help/unhappy.html.erb
    app/views/layouts/admin.html.erb
    app/views/layouts/default.html.erb
    app/views/password_changes/edit.html.erb
    app/views/projects/classifies/_describe_state.html.erb
    app/views/projects/classifies/_sidebar.html.erb
    app/views/projects/classifies/show.html.erb
    app/views/projects/dataset/keys/_select_key.html.erb
    app/views/projects/dataset/show.html.erb
    app/views/projects/extracts/_form.html.erb
    app/views/projects/extracts/_sidebar.html.erb
    app/views/projects/extracts/show.html.erb
    app/views/projects/projects/_project_nav.html.erb
    app/views/projects/projects/show.html.erb
    app/views/request/_after_actions.html.erb
    app/views/request/_attachments.html.erb
    app/views/request/_incoming_correspondence.html.erb
    app/views/request/_outgoing_correspondence.html.erb
    app/views/request/_share_by_link.html.erb
    app/views/request/_state_transition.html.erb
    app/views/request/details.html.erb
    app/views/request/events/_comment.html.erb
    app/views/request/index.html.erb
    app/views/request/list.html.erb
    app/views/request/show.text.erb
    app/views/request_mailer/old_unclassified_updated.text.erb
    app/views/upload_response/new.html.erb
    app/views/user/_show_user_info.html.erb
    app/views/user/_signup.html.erb
    app/views/user/contact.html.erb
    app/views/user/rate_limited.html.erb
    app/views/user/show/_show_profile.html.erb
    app/views/user/signchangeemail.html.erb
    app/views/user/signchangeemail_confirm.html.erb
    app/views/user/wrong_user.html.erb
    app/views/user_mailer/already_registered.text.erb

# 0.45.6.0

## Highlighted Features

* Sanitise RTF to HTML conversion (Gareth Rees)

# 0.45.5.0

## Highlighted Features

* Fix visibility check for attachments when downloading a batch request as a zip
  file (Gareth Rees)

# 0.45.4.1

## Highlighted Features

* Use SecureRandom when generating tokens.
* This release includes an update to the commonlib submodule - you
  should be warned about this when running `rails-post-deploy`.

# 0.45.4.0

## Highlighted Features

* Fix censor rules not being applied to attachment filenames in downloads
  (Gareth Rees)

# 0.45.3.2

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)

# 0.45.3.1

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)
* Fixes for post Rails 8 upgrade issues:
  * Fix Pro metric report email for new Stripe price IDs (Graeme Porteous)
  * Fix STDOUT logging (Graeme Porteous)
  * Fix citations JSON view (Graeme Porteous)
  * Fix set reject incoming at mta rake task (Graeme Porteous)
  * Fix regular expression timeouts (Graeme Porteous)

# 0.45.3.0

## Highlighted Features

* Upgrade to Rails 8.0 (Graeme Porteous)
* Add support for Ruby 3.4 (Graeme Porteous)

# 0.45.2.0

## Highlighted Features

* Upgrade to Rails 7.2 (Graeme Porteous)
* Add support for Ruby 3.3 (Graeme Porteous)

# 0.45.1.1

* No code changes. Hotfix for missing upgrade note. See below.

# 0.45.1.0

## Highlighted Features

* Upgrade to Rails 7.1 (Graeme Porteous)
* Update Rails application framework defaults (Graeme Porteous)
* Drop support for Ruby 3.1 (Graeme Porteous)

## Upgrade Notes

* _Required:_ The storage configuration needs to be regenerated to include the
  new modifications. Please add the `local` storage as specified in
  `config/storage.yml-example`.

* _Required:_ This upgrade requires upgrading Ruby from 3.1 to 3.2 or later.

* _Required:_ There are some database structure updates so remember to run:

      bin/rails db:migrate

# 0.45.0.0

## Highlighted Features

* Localise alert email subjects in the receiver's language (Anders Lindeberg)
* Remove deprecated Google Chart from request game (Gareth Rees)
* Migrated from Stripe Plans to Stripe Prices (Graeme Porteous)
* Change notes so that records tagged with `name:value` will be associated with
  notes tagged as `name` (Graeme Porteous)
* Upgrade Stripe API version (Graeme Porteous)
* Drop support for Azure storage (Graeme Porteous)
* Add basic Citation searching in admin UI (Gareth Rees)
* Improve citations admin to allow title and description updates (Graeme
  Porteous)
* Add public citations view (Graeme Porteous)
* Add project dataset question "select" format (Graeme Porteous)
* Fix script/mailin when multiple EXCEPTION_NOTIFICATIONS_TO addresses are
  specified (Graeme Porteous)
* Add example logrotate configuration (Graeme Porteous)
* Switch application server from Thin to Puma (Graeme Porteous)
* Fix rendering invoices page when there are discounted Pro subscription (Graeme
  Porteous)
* Drop support for Ruby 3.0 (Graeme Porteous)
* Allow projects owners to publish datasets (Graeme Porteous)
* Add comment deletion (Helen Cross, Graeme Porteous, Gareth Rees)
* Show and allow creation of citations from info request batch pages (Graeme
  Porteous)
* Allow pro users to create and manage Projects (Graeme Porteous)
* Improve Xapian queue health check (Graeme Porteous)
* Improve nginx configuration file for Sidekiq Web UI (Graeme Porteous)
* View user profile photos from admin list of users (Gareth Rees)
* Update user email to be sent from the blackhole address (Graeme Porteous)
* Remove ability to publicly view authority contact email addresses to prevent
  harvesting (Gareth Rees)
* Fix issues loading tags containing `.` or `/` in admin UI (Graeme Porteous)
* Change docker scripts to not require bash (Anders Lindeberg)
* Prevent multiple require admin emails from being sent (Graeme Porteous)
* Allow requests to be browsed by category (Graeme Porteous)
* Add default value and not null constraint to `CensorRule#regexp` (Gareth Rees)
* Allow requests to be listed and filtered by tag (Graeme Porteous)
* Fix admin error when authority are missing an email address (Graeme Porteous)
* Allow categories to have notes associated with them (Graeme Porteous)
* Add styling option and rich text editor to the notes admin (Graeme Porteous)
* Strengthen 2FA warning. Users *must* remember to keep this code safe (Gareth
  Rees)
* Broaden citation type classifications to cover wider thematic areas and add
  "campaigning" type (Gareth Rees, Graeme Porteous)
* Treat unstemmed words as normal search terms. (Matthew Somerville)
* Update `/alaveteli_pro` base path to `/pro` (Alexander Griffen, Graeme
  Porteous)
* Change use of `/alaveteli_pro/info_requests/{request}` to instead appear as
  `/request/{request}` (Alexander Griffen, Graeme Porteous)
* Remove locale prefixes from URLs (Alexander Griffen, Graeme Porteous)
* Update Twitter/X logos and wording (Lucas Cumsille Montesinos)
* Fix missing headers when exporting Project data (Gareth Rees)
* Reduce amount of storage related background jobs (Graeme Porteous)
* Add automatic parsing of emails contain Excel spreadsheets (Graeme Porteous)
* Improve rendering of admin hidden request prominence and explanations (Graeme
  Porteous)
* Add admin list of all citations (Gareth Rees)
* Improve redirection flow after user account closure actions (Gareth Rees)
* Fix duplicated attachment masking jobs (Graeme Porteous)
* Display metadata on admin attachment views (Graeme Porteous)
* Change request URL patterns to be member routes (Alexander Griffen, Graeme
  Porteous)
* Change request URL patterns to only use titles rather than request IDs
  (Alexander Griffen, Graeme Porteous)
* Colourise holding pen guess scores (Gareth Rees)
* Fix default holding pen guess scores (Gareth Rees)
* Add support for Debian 12 "Bookworm" (Graeme Porteous)
* Add support for Ubuntu 22.04 LTS "Jammy Jellyfish" (Graeme Porteous)
* Update alert daemon from init script to systemd (Sam Pearson)
* Update incoming mail poller daemon from init script to systemd (Sam Pearson)
* Update notification daemon from init script to systemd (Sam Pearson)
* Add basic admin notes index page (Gareth Rees)
* Restore delivery status notification attachment note (Gareth Rees)
* Explore CSV files in a Datasette Lite instance (Gareth Rees)
* Add link from incoming message to admin page for attachments (Gareth Rees)
* Add XLS & XLSX spreadsheet analyser to automatically detect hidden data (Helen
  Cross, Graeme Porteous)
* Update attachment processing to automatically rebuild if cached file goes
  missing (Graeme Porteous)
* Allow `InfoRequest` to be categorised (Graeme Porteous)
* Replace public body categories with generalised categories (Graeme Porteous)
* Add admin links to and from batch request show action (Graeme Porteous)
* Update request base calculated status for internal reviews (Graeme Porteous)
* Automatically apply `not_many_requests` tag to bodies who don't have many
  public requests so that they can be found in a public list or have tag-based
  notes applied (Gareth Rees)
* Improve background job performance by limiting the number `NotifyCacheJob`
  jobs created (Graeme Porteous)
* Signpost key user administration contributions for requests on request list
  pages (Gareth Rees)
* Signpost users to find new contact details for requests with delivery errors
  (Gareth Rees)
* Add admin view of unmasked version of main body part attachments (Gareth Rees)
* Add internal ID number to authority CSV download (Alex Parsons, Graeme
  Porteous)
* Don't show users that have closed their account or been banned on leaderboards
  (Chris Mytton)

## Upgrade Notes

* _Required:_ This upgrade requires upgrading Ruby from 3.0 to 3.1 or later.
  We recommend upgrading to the Ruby 3.2.

* _Required:_ There are some database structure updates so remember to run:

      bin/rails db:migrate

* _Required:_ To migrate to the new `Category` feature, please run:

      bin/rails temp:migrate_public_body_categories

* _Required:_ This release transitions the application server from Thin to
  Puma. Ensure to remove `/etc/init.d/alaveteli` or
  `/etc/init.d/alaveteli-thin`, if either exists, and create the systemd service
  for Puma. You can generate this by running `rake config_files:convert_daemon
  DAEMON=puma.service`. For detailed instructions, refer to [the
  documentation](https://alaveteli.org/docs/installing/cron_and_daemons/#puma).

* _Required:_ This release drops support for Azure storage. This is because the
  Azure gem hasn't been updated in a long time and is preventing upgrades and
  feature development. If you depend on this gem for storage please migrate to
  a different storage backend before upgrading. We're not expecting other sites
  to have used this gem but if you do please reach out if you need assistance
  migrating.

* _Optional:_ Bodies with not many requests will automatically get tagged
  `not_many_requests` as they are updated. If you want to automatically tag them
  all in one go, run the following from the app root directory:

      bin/rails runner "PublicBody.where('info_requests_visible_count < ?', PublicBody.not_many_public_requests_size).each(&:save)"

* _Optional:_ This release updates the alert, notification and mail poller daemons
  from init scripts to use systemd. Please remove `/etc/init.d/alaveteli-alert-tracks`,
  `/etc/init.d/alaveteli-send-notifications` and `/etc/init.d/alaveteli-poll-for-incoming`
  then regenerate with `rake config_files:convert_daemon`.
  See [the documentation](https://alaveteli.org/docs/installing/cron_and_daemons/)
  for more information.

* _Optional:_ This release includes an example logrotate configuration. To
  generate it, execute the following command: `rake config_files:convert
  FILE=config/logrotate-example`. For detailed instructions, refer to the
  [documentation](https://alaveteli.org/docs/installing/cron_and_daemons/#generate-logrotate-configuation-optional).

* _Optional:_ There have been some changes to the example nginx configuration
  files. Please ensure you review the changes to `config/nginx.conf.example` or
  `config/nginx-ssl.conf.example` and update your production configuration if
  needed.

* _Note:_ If you have Pro pricing enabled, this release changes the Stripe API
  version from `2017-01-27` to `2020-03-02`. No changes should be necessary to
  your Stripe account.

* _Optional:_ We have moved from Stripe Plans to Stripe Prices. Previously we
  hardcoded the Stripe Plan ID of `pro`, but with changes to the Stripe
  dashboard this ID can no longer be created. Migration to the Prices API will
  allow for more flexibly, pricing changes, and multiple price points - for
  example annual pricing. For new prices you need to configure `STRIPE_PRICES`
  in `config/general.yml`.

### Changed Templates

The following templates have been changed. Please update overrides in your theme
to match the new templates.

    app/views/admin/citations/_list.html.erb
    app/views/admin/foi_attachments/edit.html.erb
    app/views/admin/info_request_batches/_admin_columns.html.erb
    app/views/admin/notes/_form.html.erb
    app/views/admin/notes/_locale_fields.html.erb
    app/views/admin/notes/_note.html.erb
    app/views/admin/notes/_show.html.erb
    app/views/admin/notes/edit.html.erb
    app/views/admin/notes/new.html.erb
    app/views/admin/outgoing_messages/snippets/_form.html.erb
    app/views/admin/outgoing_messages/snippets/_locale_fields.html.erb
    app/views/admin_announcements/_form.html.erb
    app/views/admin_announcements/_locale_fields.html.erb
    app/views/admin_announcements/edit.html.erb
    app/views/admin_announcements/new.html.erb
    app/views/admin_comment/edit.html.erb
    app/views/admin_general/_admin_navbar.html.erb
    app/views/admin_general/_edit_outgoing.html.erb
    app/views/admin_public_body/_form.html.erb
    app/views/admin_public_body/_locale_fields.html.erb
    app/views/admin_public_body/_tag_help.html.erb
    app/views/admin_public_body/edit.html.erb
    app/views/admin_public_body/import_csv.html.erb
    app/views/admin_public_body/new.html.erb
    app/views/admin_public_body_categories/_category_list_item.html.erb
    app/views/admin_public_body_categories/_form.html.erb
    app/views/admin_public_body_categories/_heading_list.html.erb
    app/views/admin_public_body_categories/_locale_fields.html.erb
    app/views/admin_public_body_categories/edit.html.erb
    app/views/admin_public_body_categories/index.html.erb
    app/views/admin_public_body_categories/new.html.erb
    app/views/admin_public_body_headings/_form.html.erb
    app/views/admin_public_body_headings/_locale_fields.html.erb
    app/views/admin_public_body_headings/edit.html.erb
    app/views/admin_public_body_headings/new.html.erb
    app/views/admin_raw_email/_holding_pen.html.erb
    app/views/admin_request/hidden_user_explanation.text.erb
    app/views/admin_request/show.html.erb
    app/views/admin_track/_some_tracks.html.erb
    app/views/admin_user/_user_table.html.erb
    app/views/alaveteli_pro/batch_request_authority_searches/_browse.html.erb
    app/views/alaveteli_pro/batch_request_authority_searches/_public_bodies.html.erb
    app/views/alaveteli_pro/dashboard/_sidebar.html.erb
    app/views/alaveteli_pro/dashboard/index.html.erb
    app/views/alaveteli_pro/general/_nav_items.html.erb
    app/views/alaveteli_pro/info_request_batches/_info_request_batch.html.erb
    app/views/alaveteli_pro/info_requests/_after_actions.html.erb
    app/views/alaveteli_pro/info_requests/index.html.erb
    app/views/alaveteli_pro/invoices/_invoice.html.erb
    app/views/alaveteli_pro/plans/_pricing_tiers.html.erb
    app/views/alaveteli_pro/plans/index.html.erb
    app/views/alaveteli_pro/plans/show.html.erb
    app/views/alaveteli_pro/subscriptions/_cancel_subscription.html.erb
    app/views/alaveteli_pro/subscriptions/_subscription.html.erb
    app/views/alaveteli_pro/subscriptions/index.html.erb
    app/views/citations/new.html.erb
    app/views/comment/_single_comment.html.erb
    app/views/comment/_suggestions.html.erb
    app/views/followups/_choose_recipient.html.erb
    app/views/followups/_followup.html.erb
    app/views/general/_frontpage_requests_list.html.erb
    app/views/general/_nav_items.html.erb
    app/views/general/_responsive_topnav.html.erb
    app/views/general/_search_latest.html.erb
    app/views/general/blog.html.erb
    app/views/info_request_batch/_batch_sent.html.erb
    app/views/info_request_batch/_downloads.html.erb
    app/views/info_request_batch/show.html.erb
    app/views/layouts/admin.html.erb
    app/views/layouts/default.html.erb
    app/views/one_time_passwords/show.html.erb
    app/views/projects/projects/show.html.erb
    app/views/public_body/_more_info.html.erb
    app/views/public_body/list.html.erb
    app/views/public_body/view_email.html.erb
    app/views/public_body/view_email_captcha.html.erb
    app/views/reports/new.html.erb
    app/views/request/_act.html.erb
    app/views/request/_after_actions.html.erb
    app/views/request/_attachments.html.erb
    app/views/request/_citations.html.erb
    app/views/request/_incoming_correspondence.html.erb
    app/views/request/_list_results.html.erb
    app/views/request/_outgoing_correspondence.html.erb
    app/views/request/_request_filter_form.html.erb
    app/views/request/_request_listing_single.html.erb
    app/views/request/_request_sent.html.erb
    app/views/request/_sidebar_request_listing.html.erb
    app/views/request/_wall_listing.html.erb
    app/views/request/details.html.erb
    app/views/request/list.html.erb
    app/views/request/new.html.erb
    app/views/request/show.text.erb
    app/views/request_game/play.html.erb
    app/views/widgets/new.html.erb
    app/views/widgets/show.html.erb

# 0.44.1.0

## Highlighted Features

* Sanitise RTF to HTML conversion (Gareth Rees)

# 0.44.0.3

## Highlighted Features

* Use SecureRandom when generating tokens.
* This release includes an update to the commonlib submodule - you
  should be warned about this when running `rails-post-deploy`.

# 0.44.0.2

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)

# 0.44.0.1

## Highlighted Features

* Backport change to Xapian compact script to facilitate change from sysvinit to
  systemd (Sam Pearson, Graeme Porteous)
* Updated translations from Transifex (Graeme Porteous)

# 0.44.0.0

## Highlighted Features

* Improve handling of messages with multiple email addresses (Alexander Griffen)
* Fix admin timeline filters (Helen Cross, Graeme Porteous)
* Update Docker environment scripts (Graeme Porteous)
* Allow authority disclosure log URLs to be translated (Graeme Porteous)
* Remove Vagrant development boxes (Graeme Porteous)
* Improve calculation of authority home pages (Gareth Rees)
* Apply attachment censor rules and masks in the background (Graeme Porteous)
* Remove "inline" background job processing (Graeme Porteous)
* Add Xapian background job queue (Graeme Porteous)
* Single request guess delivery (Alexander Griffen, Graeme Porteous)
* Detect request email addresses in BCC/Received by headers (Alexander Griffen)
* Add disclosure log to authority JSON (Graeme Porteous)
* Add notify varnish cache job (Matthew Somerville, Graeme Porteous)
* Improve user comment anonymisation (Graeme Porteous)
* Show admin users previous names and slugs (Graeme Porteous)
* Add ability for users to change their name (Graeme Porteous)
* Separate admin account closure actions (Alexander Griffen, Gareth Rees)
* Make user content limit configurable (Gareth Rees)
* Add CSV files to Google Doc Viewer and refactoring (Gareth Rees)
* Show authority notes in admin (Helen Cross)
* Fix IP address matching in user spam scorer (Graeme Porteous)
* Fix logging duplicate events (Matthew Somerville)
* Fix favicon web server configuration (Graeme Porteous)
* Fix asset compilation issues (Graeme Porteous)
* Fix POP poller timeouts (Graeme Porteous)
* Code linting updates and refactoring (Alexander Griffen)
* Dependencies upgrades (Graeme Porteous)

## Highlighted Pro Features

* View and download subscription invoices (Graeme Porteous)
* Add subscription started webhook state (Graeme Porteous)
* Update Stripe token information (Graeme Porteous)
* Improve batch request sending memory limit (Laurent Savaete)
* Fix draft batch request composition bug (Graeme Porteous)

## Upgrade Notes

* _Note:_ There has been some issues with the "inline" background job mode
  introduced in 0.43.0.0. This meant not all jobs were being executed so we
  which caused errors. We have decided to removed this option so please switch
  to "server" mode which means setting up Redis and Sidekiq. See the upgrade
  notes from v0.43.0.0 for instructions on how to do this.

* _Required:_ Please update your `config/sidekiq.yml` file to include the
  `xapian` queue and limit option. See `config/sidekiq.yml-example` as an
  example.

* _Required:_ There are some database structure updates so remember to run:

      bin/rails db:migrate

* _Required:_ To populate `OutgoingMessage#from_name`, please run:

      bin/rails temp:populate_outgoing_message_from_name

* _Required:_ Migrate current `User#url_name` to a new slug model, please run:

      bin/rails temp:migrate_user_slugs

* _Required:_ Migrate `PublicBody#disclosure_log` to transaction model, please
  run:

      bin/rails temp:migrate_disclosure_log

* _Note:_ This release allow users to rename their user account but this is for
  requests going forward. This is due to the possibility of authorities replying
  to past requests with the user's previous name so we can't 100% disassociated
  past requests or annotations from the user's previous name.

* _Note:_ If you use Varnish hosts as a caching layer, Alaveteli can now
  automatically clear cached pages when request/user/other content is changed.
  This is done by making `BAN` and `PURGE` requests to your Varnish hosts. Set
  `VARNISH_HOST` in `config/general.yml` if you want to enable this but this
  may also require changes to how your Varnish hosts are configured. If you want
  help setting this up please contact us.

* _Note:_ If you were using Vagrant development boxes these are now unsupported.
  Please switch to using Docker. See:
  https://alaveteli.org/docs/installing/docker/

### Changed Templates

The following templates have been changed. Please update overrides in your theme
to match the new templates.

    app/views/admin/blog_posts/_about.html.erb
    app/views/admin/notes/_show.html.erb
    app/views/admin_announcements/_form.html.erb
    app/views/admin_incoming_message/bulk_destroy.html.erb
    app/views/admin_outgoing_message/edit.html.erb
    app/views/admin_public_body/_one_list.html.erb
    app/views/admin_raw_email/_holding_pen.html.erb
    app/views/admin_request/_some_annotations.html.erb
    app/views/admin_request/show.html.erb
    app/views/admin_user/edit.html.erb
    app/views/admin_user/show.html.erb
    app/views/alaveteli_pro/batch_request_authority_searches/_public_bodies.html.erb
    app/views/alaveteli_pro/subscriptions/index.html.erb
    app/views/comment/rate_limited.html.erb
    app/views/followups/_followup.html.erb
    app/views/layouts/admin.html.erb
    app/views/notification_mailer/daily_summary.text.erb
    app/views/request/_after_actions.html.erb
    app/views/request/_attachments.html.erb
    app/views/request/_citations.html.erb
    app/views/request/_outgoing_correspondence.html.erb
    app/views/request/_outgoing_correspondence.text.erb
    app/views/request/request_subtitle/allow_new_responses_from/_authority_only.html.erb
    app/views/request/request_subtitle/allow_new_responses_from/_nobody.html.erb
    app/views/user/show/_show_profile.html.erb
    app/views/users/messages/rate_limited.html.erb

# 0.43.3.0

## Highlighted Features

* Sanitise RTF to HTML conversion (Gareth Rees)

# 0.43.2.2

## Highlighted Features

* Use SecureRandom when generating tokens.
* This release includes an update to the commonlib submodule - you
  should be warned about this when running `rails-post-deploy`.

# 0.43.2.1

## Highlighted Features

* Backport change to Xapian compact script to facilitate change from sysvinit to
  systemd (Sam Pearson, Graeme Porteous)

# 0.43.2.0

## Highlighted Features

* Fix loading of custom request state defined in themes (Laurent Savaete, Graeme
  Porteous)
* Updated translations from Transifex (Graeme Porteous)

## Upgrade Notes

* _Note:_ Since 0.43.0.0 with the bump to Rails 7 we are now using a new Ruby
  code autoloader. Theme maintainers might need to change non-default Ruby files
  or apply a change similar to the one made in this release to fix loading
  custom request states. See: https://github.com/mysociety/alaveteli/pull/7951

# 0.43.1.0

## Highlighted Features

* Add support for [Cookieless Google Analytics
  4](https://github.com/mysociety/alaveteli/wiki/Cookieless-Google-Analytics-4)
  (Alex Parsons, Graeme Porteous)
* Updated translations from Transifex (Graeme Porteous)

# 0.43.0.2

## Highlighted Features

* Fix minor bug where users with no limit flag set would be prevented from
  leaving annotations (Graeme Porteous)
* Updated translations from Transifex (Graeme Porteous)

# 0.43.0.1

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)

# 0.43.0.0

## Highlighted Features

* Improve censor rules comment editing (Alexander Griffen)
* Reduce the visual prominence of defunct bodies in lists (Gareth Rees)
* Improve application health metrics (Graeme Porteous)
* Add ability to display blog posts on request/authority page sidebars using
  tags (Graeme Porteous)
* Adding localisation to resent notice (Miroslav Schlossberg, Graeme Porteous)
* Add ability to paginate through requests in a batch (Gareth Rees)
* Add list of batch requests to admin user page (Gareth Rees)
* Add daily limit to user message creation (Gareth Rees)
* Add project leaderboards (Alexander Griffen)
* Add background job processing (Graeme Porteous)
* Add rate limiting to comment creation (Gareth Rees)
* Fix bug preventing ex-pro users follow up to still-private requests (Gareth
  Rees, Graeme Porteous)
* Make it clearer that usernames are published (Gareth Rees)
* Add spam term checking to user to user messages (Gareth Rees)
* Install script improvements (Graeme Porteous)
* Update passenger config (Graeme Porteous)
* Removed legacy event params (Graeme Porteous)
* Removed legacy notes (Graeme Porteous)
* Fix rendering of notes on request new (Graeme Porteous)
* Add support for Ruby 3.2 (Graeme Porteous)
* Add support for Ruby 3.1 (Graeme Porteous)
* Upgrade to Rails 7 (Graeme Porteous)
* Improve processing of large PDF attachments (Graeme Porteous)
* Add support for Ruby 3.0 (Graeme Porteous)
* Drop support for Ruby 2.7 (Graeme Porteous)
* Code linting (Alexander Griffen, Graeme Porteous)
* Dependencies upgrades (Alexander Griffen, Graeme Porteous)

## Upgrade Notes

* _Required:_ This upgrade requires upgrading Ruby from 2.7 to 3.x. Alaveteli
  can now run on all supported 3.x versions. We recommend upgrading to the 3.2.
  See: https://github.com/mysociety/alaveteli/wiki/Migrating-an-existing-Alaveteli-site-from-Ruby-2.7-to-3.x

* _Required:_ For the new background job processing feature you'll need Redis
  Server, a popular open-source in-memory data store. And you'll need Sidekiq
  an efficient background job processor for Ruby:

  1. install Redis Server by running:

          sudo apt-get install redis-server

  2. configure Sidekiq to run when your server starts by creating
     `/etc/systemd/system/alaveteli.sidekiq.service` from
     `config/sidekiq.service.example`. And running:

          systemctl enable alaveteli.sidekiq.service
          systemctl daemon-reload

* _Required:_ There are some database structure updates so remember to run:

      bin/rails db:migrate

* _Optional:_ To upgrade the Ruby version in your development Docker container
  please run:

      docker/reset

* _Note:_ This release will be the last to support anonymous "external requests"
  created by the API. If you rely on the API to create or update requests then
  please contact us as it is our current intention to make the API read-only for
  the next release.

* _Note:_ This release will be the last to officially support Ubuntu Focal
  20.04. With the next release we will recommend using Ubuntu Jammy 22.04 LTS.
  Although using Focal might still work as it will still be within Ubuntu's
  long term support window. Please bear this in mind for future upgrades.

### Changed Templates

    app/views/admin/tags/_tagging.html.erb
    app/views/admin/users/_sign_in_table.html.erb
    app/views/admin_censor_rule/_form.html.erb
    app/views/admin_censor_rule/_list.html.erb
    app/views/admin_censor_rule/index.html.erb
    app/views/admin_comment/edit.html.erb
    app/views/admin_general/_admin_navbar.html.erb
    app/views/admin_general/_edit_comment.html.erb
    app/views/admin_general/stats.html.erb
    app/views/admin_public_body/_public_body.html.erb
    app/views/admin_public_body/show.html.erb
    app/views/admin_request/show.html.erb
    app/views/admin_user/edit.html.erb
    app/views/admin_user/show.html.erb
    app/views/alaveteli_pro/general/_nav_items.html.erb
    app/views/alaveteli_pro/info_request_batches/_message_preview.html.erb
    app/views/alaveteli_pro/info_requests/_batch.html.erb
    app/views/alaveteli_pro/info_requests/_message_preview.html.erb
    app/views/alaveteli_pro/info_requests/_select_authority_form.html.erb
    app/views/alaveteli_pro/info_requests/_sidebar.html.erb
    app/views/alaveteli_pro/info_requests/new.html.erb
    app/views/alaveteli_pro/plans/_pricing_tiers.html.erb
    app/views/comment/rate_limited.html.erb
    app/views/general/_nav_items.html.erb
    app/views/general/blog.html.erb
    app/views/general/frontpage.html.erb
    app/views/health/checks/index.html.erb
    app/views/projects/projects/show.html.erb
    app/views/public_body/_body_listing_single.html.erb
    app/views/public_body/show.html.erb
    app/views/request/_batch.html.erb
    app/views/request/_resent_outgoing_correspondence.html.erb
    app/views/request/_resent_outgoing_correspondence.text.erb
    app/views/request/_sidebar.html.erb
    app/views/request/new.html.erb
    app/views/request/preview.html.erb

# 0.42.1.0

## Highlighted Features

* Sanitise RTF to HTML conversion (Gareth Rees)

# 0.42.0.2

## Highlighted Features

* Use SecureRandom when generating tokens.
* This release includes an update to the commonlib submodule - you
  should be warned about this when running `rails-post-deploy`.

# 0.42.0.1

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)

# 0.42.0.0

## Highlighted Features

* Use CSV output and ignore case for `users:count_per_domain` stats (Gareth
  Rees)
* Improve storage of event parameter data (Graeme Porteous)
* Allow admins to destroy post redirects (Gareth Rees)
* Add initial administration UI for batch requests (Gareth Rees)
* Add ability to hide individual attachments using prominence (Graeme Porteous)
* Refactor requests, outgoing messages, incoming messages and attachments
  prominence to be consistent and reusable (Graeme Porteous)
* Fix categorisation game total requests count (Gareth Rees)
* Add count of requests in each prominence state to body and user admin pages
  (Gareth Rees)
* Update `all-authorities.csv` endpoint to download and cache file nightly
  (Graeme Porteous)
* Improved notes feature, allowing multiple notes to be associated with bodies
  and requests. Association can either be direct or via a tag. Tagged notes are
  useful for displaying one note to a subset of bodies or requests which are all
  tagged with the same tag (Gareth Rees, Graeme Porteous, Lucas Cumsille
  Montesinos)
* Add administration UI for notes (Graeme Porteous)
* Add administration UI for tags (Graeme Porteous)
* Allow outgoing messages, incoming messages to be tagged (Graeme Porteous)
* Automatically apply `missing_email` tag to bodies who are missing a request
  email so that they can be found in a public list (Gareth Rees)
* Improve linking from outgoing & incoming message admin pages (Gareth Rees)
* Allow admins to destroy user post redirects (Gareth Rees)
* Use correct mime type for cached CSV attachments (Gareth Rees)
* Improvements to the admin object columns listings (Gareth Rees, Graeme
  Porteous)
* Protect mass-tag update buttons in admin bodies lists (Gareth Rees)
* Dependencies upgrades (Alexander Griffen, Graeme Porteous)

## Highlighted Pro Features

* Allow former pro to classify embargo requests (Graeme Porteous)

## Upgrade Notes

* This will the last release to support Vagrant development boxes. Please switch
  to using Docker. See: https://alaveteli.org/docs/installing/docker/

* _Required:_ There are some database structure updates so remember to run:

      bin/rails db:migrate

* _Required:_ Bodies with existing notes will need to be migrated to the new
  notes model. This has to be done, before release 0.43, by running:

      bin/rails temp:migrate_public_body_notes

* _Required:_ Convert YAML data which can't be parsed by Ruby's new YAML
  library. This has to be done, before release 0.43, by running:

      bin/rails temp:convert_syck_to_psych_yaml

* _Required:_ Fix objects stored as YAML data which can't be decoded correctly.
  This has to be done, before release 0.43, by running:

      bin/rails temp:fix_old_objects_in_yaml

* _Required:_ Populate new event data database column. This will ensure old
  data is correctly sanitised so raw Ruby objects aren't stored. This has to be
  done, before release 0.43, by running:

      bin/rails temp:sanitise_and_populate_events_params_json

  After running these tasks all of your `InfoRequestEvent` objects should have a
  populated `param` column. This can be checked by running:

      bin/rails runner "p InfoRequestEvent.where(params: nil).count"

  If this does not return `0` or the tasks error then
  [please message us](https://groups.google.com/forum/#!forum/alaveteli-dev) as
  the old `params_yaml` will be removed in the next release.

* _Required:_ The crontab needs to be regenerated to include the new
  modifications:
  https://alaveteli.org/docs/installing/cron_and_daemons/#generate-crontab

* _Optional:_ Bodies missing a request email will automatically get tagged
  `missing_email` as they are updated. If you want to automatically tag them all
  in one go, run:

      bin/rails runner "PublicBody.without_request_email.each(&:save)"

### Changed Templates

    app/views/admin/outgoing_messages/snippets/index.html.erb
    app/views/admin/users/sign_ins/index.html.erb
    app/views/admin_announcements/index.html.erb
    app/views/admin_comment/edit.html.erb
    app/views/admin_comment/index.html.erb
    app/views/admin_general/_admin_navbar.html.erb
    app/views/admin_general/_change_request_summary.html.erb
    app/views/admin_general/timeline.html.erb
    app/views/admin_incoming_message/_actions.html.erb
    app/views/admin_incoming_message/_foi_attachments.html.erb
    app/views/admin_incoming_message/_intro.html.erb
    app/views/admin_incoming_message/edit.html.erb
    app/views/admin_outgoing_message/edit.html.erb
    app/views/admin_public_body/_form.html.erb
    app/views/admin_public_body/_locale_fields.html.erb
    app/views/admin_public_body/_one_list.html.erb
    app/views/admin_public_body/edit.html.erb
    app/views/admin_public_body/index.html.erb
    app/views/admin_public_body/show.html.erb
    app/views/admin_public_body_categories/_form.html.erb
    app/views/admin_public_body_categories/edit.html.erb
    app/views/admin_raw_email/show.html.erb
    app/views/admin_request/_some_annotations.html.erb
    app/views/admin_request/_some_requests.html.erb
    app/views/admin_request/edit.html.erb
    app/views/admin_request/hidden_user_explanation.text.erb
    app/views/admin_request/index.html.erb
    app/views/admin_request/show.html.erb
    app/views/admin_track/index.html.erb
    app/views/admin_user/_user_table.html.erb
    app/views/admin_user/show.html.erb
    app/views/alaveteli_pro/batch_request_authority_searches/_search_result.html.erb
    app/views/alaveteli_pro/draft_info_request_batches/_summary.html.erb
    app/views/alaveteli_pro/info_requests/_embargo_note.html.erb
    app/views/alaveteli_pro/info_requests/_select_authority_form.html.erb
    app/views/notification_mailer/expire_embargo_notification.text.erb
    app/views/outgoing_messages/delivery_statuses/show.html.erb
    app/views/public_body/_body_listing_single.html.erb
    app/views/public_body/show.html.erb
    app/views/request/_attention_requested.html.erb
    app/views/request/_bubble.html.erb
    app/views/request/_hidden_correspondence.html.erb
    app/views/request/_hidden_correspondence.text.erb
    app/views/request/_hidden_request_messages.html.erb
    app/views/request/_incoming_correspondence.html.erb
    app/views/request/_incoming_correspondence.text.erb
    app/views/request/_outgoing_correspondence.html.erb
    app/views/request/_outgoing_correspondence.text.erb
    app/views/request/_restricted_correspondence.html.erb
    app/views/request/_share_by_link.html.erb
    app/views/request/hidden.html.erb
    app/views/request/hidden_correspondence.html.erb
    app/views/request/new.html.erb
    app/views/request/new_defunct.html.erb
    app/views/request/show.html.erb
    app/views/request/show.text.erb

# 0.41.2.0

## Highlighted Features

* Sanitise RTF to HTML conversion (Gareth Rees)

# 0.41.1.2

## Highlighted Features

* Use SecureRandom when generating tokens.
* This release includes an update to the commonlib submodule - you
  should be warned about this when running `rails-post-deploy`.

# 0.41.1.1

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)

# 0.41.1.0

## Highlighted Features

* Add simple classification game milestone celebration (Gareth Rees)
* Remove legacy batch request interface (Graeme Porteous)
* Dependencies upgrades (Graeme Porteous)

## Highlighted Pro Features

* Enable the batch category picker for all new Pro users (Graeme Porteous)

## Upgrade Notes

* To enable the batch category picker for current Pro users you can run
  `bin/rails users:pro:enable_features`.

### Changed Templates

    app/views/admin_general/timeline.html.erb
    app/views/request/select_authority.html.erb
    app/views/request_game/play.html.erb

# 0.41.0.0

## Highlighted Features

* Improve admin authorisation for embargoed content (Laurent Savaete, Graeme
  Porteous)
* Fixes some colour contrast accessibility issues (Lucas Cumsille Montesinos)
* Clarify `foi_no` special tag usage in admin UI (Gareth Rees)
* Make law used clearer on authority page (Gareth Rees)
* Add mass "delete tag" button for authorities in admin UI (Graeme Porteous)
* Add drag and drop handles to admin category interface (Gareth Rees)
* Improve spam notification messages with IP and country (Gareth Rees, Graeme
  Porteous)
* Remove Gaze support (Graeme Porteous)
* GitHub Action permission (Naveen Srinivasan, Graeme Porteous)
* Add clarification request button to incoming message admin actions (Gareth
  Rees)
* Show day of week in admin timeline (Gareth Rees)
* Improve admin CSV upload error prominence (Gareth Rees)
* Show all applicable censor rules on admin request pages (Gareth Rees)
* Track IP addresses associated with User sign ins if configured (Gareth Rees)
* Improve authorities questions radio button styling (Lucas Cumsille Montesinos)
* Add Xapian Job count health check (Graeme Porteous)
* Add "revert log in as" feature for admins (Graeme Porteous)
* Add admin user scopes tabs (Gareth Rees, Graeme Porteous)
* Show citations on admin pages (Gareth Rees)
* Show public body change request notes on body edit page (Gareth Rees)
* Show public body change request notes in the admin summary (Gareth Rees)
* Link to Public Body Change Request source URLs in admin interface (Gareth
  Rees)
* Admin styles for page printing or saving as PDF (Lucas Cumsille Montesinos)
* Add support `ActiveStorage` for attachments (Graeme Porteous)
* Block sign ups from restricted countries (Gareth Rees)
* Improve comment metadata on comment edit page (Gareth Rees)
* Improve comment metadata on comment listings (Gareth Rees)
* Add extra common one-click user ban reasons (Gareth Rees)
* Improve admin page browser tab titles (Gareth Rees)
* Show who made each edit on public body admin pages (Gareth Rees)
* Cap number of annotations a user can make in a day (Gareth Rees)
* Add "select all" button for annotations on admin pages (Gareth Rees)
* Fix rendering of refusal advice overflow (Lucas Cumsille Montesinos)
* Add support `ActiveStorage` for raw emails (Graeme Porteous)
* Add canned censor rule replacement reasons (Gareth Rees)
* Localise stripping of salutations (Gareth Rees)
* Ensure comments are reindexed after a bulk visibility change (Gareth Rees)
* Reduce attractiveness of Alaveteli to spammers by only showing user "about me"
  profile text to logged in users, or when the user has been manually marked as
  genuine (Gareth Rees)
* Add `/tor` path for redirecting sign ups from Tor at the webserver level
  (Gareth Rees)
* Add donate link to request page sidebar (Lucas Cumsille Montesinos, Gareth
  Rees)
* Upgrade to Rails 6.1 (Graeme Porteous)
* Preparation for Rails 7.0 upgrade (Graeme Porteous)
* Drop support for Ruby 2.5 (Graeme Porteous)
* Drop support for Ruby 2.6 (Graeme Porteous)
* Drop support for Debian 9 Stretch (Graeme Porteous)
* Drop support for Debian 10 Buster (Graeme Porteous)
* Drop support for Ubuntu 18.04 Bionic (Graeme Porteous)
* Continued code refactoring and improvements (Gareth Rees, Graeme Porteous)
* Dependencies upgrades (Graeme Porteous)

## Highlighted Pro Features

* Add batch authority count (Graeme Porteous)
* Improve batch duplication detection (Graeme Porteous)
* Add batch category UI improvements (Graeme Porteous)
* Add batch category performance improvements (Graeme Porteous)
* Add feature groups to grant access to multiple features based on user roles
  (Graeme Porteous)

## Upgrade Notes

* **IMPORTANT! We no longer support PostgreSQL 9.6**. Please upgrade to at least
  version 13.5 before upgrading Alaveteli.
  See: https://www.postgresql.org/docs/13/release-13-5.html
* There are some database structure updates so remember to run
  `bin/rails db:migrate`
* Run `bin/rails temp:remove_orphan_raw_email_records` to remove any old raw
  email records which don't have an associated incoming message or raw file on
  disk.
* Run `bin/rails temp:populate_incoming_message_from_email` to cache incoming
  from email addresses, this will improve performance by saving unnecessary
  loading the raw emails files.
* This release is the last to support the old raw emails and attachment file
  stores. Please switch to `ActiveStorage` now by:
  1. creating `config/storage.yml` from `config/storage.yml-example`. By
     default this will use an on disk store as previously, but also adds the
     option to use a cloud backed storage providers.
  2. Edit the configuration if you wish to migrate to cloud storage. See
     https://alaveteli.org/docs/installing/storage
  3. Once configured run `bin/rails storage:migrate` to migrate your files.
     This can happen in the background while the application is running but
     must be carried out before upgrading to release 0.42.
* Set `USER_SIGN_IN_ACTIVITY_RETENTION_DAYS` to a value greater than 0 to record
  IP addresses of user sign ins. There's an associated `config/crontab-example`
  update to purge records outside of the retention period.

### Changed Templates

The following templates have been changed. Please update overrides in your theme
to match the new templates.

    app/views/admin_censor_rule/_form.html.erb
    app/views/admin_censor_rule/_show.html.erb
    app/views/admin_comment/edit.html.erb
    app/views/admin_comment/index.html.erb
    app/views/admin_general/_admin_navbar.html.erb
    app/views/admin_general/_change_request_summary.html.erb
    app/views/admin_general/_to_do_list.html.erb
    app/views/admin_general/stats.html.erb
    app/views/admin_general/timeline.html.erb
    app/views/admin_incoming_message/_actions.html.erb
    app/views/admin_incoming_message/_intro.html.erb
    app/views/admin_incoming_message/bulk_destroy.html.erb
    app/views/admin_public_body/_form.html.erb
    app/views/admin_public_body/_one_list.html.erb
    app/views/admin_public_body/edit.html.erb
    app/views/admin_public_body/import_csv.html.erb
    app/views/admin_public_body/index.html.erb
    app/views/admin_public_body/missing_scheme.html.erb
    app/views/admin_public_body/new.html.erb
    app/views/admin_public_body/show.html.erb
    app/views/admin_public_body_categories/_category_list_item.html.erb
    app/views/admin_public_body_categories/_form.html.erb
    app/views/admin_public_body_categories/_heading_list.html.erb
    app/views/admin_public_body_headings/_form.html.erb
    app/views/admin_raw_email/show.html.erb
    app/views/admin_request/_some_annotations.html.erb
    app/views/admin_request/_some_requests.html.erb
    app/views/admin_request/index.html.erb
    app/views/admin_request/show.html.erb
    app/views/admin_track/_some_tracks.html.erb
    app/views/admin_user/_form.html.erb
    app/views/admin_user/_user_table.html.erb
    app/views/admin_user/banned.html.erb
    app/views/admin_user/edit.html.erb
    app/views/admin_user/index.html.erb
    app/views/admin_user/show.html.erb
    app/views/alaveteli_pro/batch_request_authority_searches/_browse.html.erb
    app/views/alaveteli_pro/batch_request_authority_searches/_public_bodies.html.erb
    app/views/alaveteli_pro/batch_request_authority_searches/index.html.erb
    app/views/alaveteli_pro/info_request_batches/_message_preview.html.erb
    app/views/alaveteli_pro/info_requests/_embargo_form.html.erb
    app/views/alaveteli_pro/plans/index.html.erb
    app/views/general/_advanced_search_tips.html.erb
    app/views/layouts/admin.html.erb
    app/views/public_body/show.html.erb
    app/views/request/_act.html.erb
    app/views/request/_incoming_correspondence.html.erb
    app/views/request/_incoming_correspondence.text.erb
    app/views/request/_outgoing_correspondence.text.erb
    app/views/request/new.html.erb
    app/views/request/show.text.erb
    app/views/track/atom_feed.atom.erb
    app/views/track_mailer/event_digest.text.erb
    app/views/user/_show_user_info.html.erb

# 0.40.2.0

## Highlighted Features

* Sanitise RTF to HTML conversion (Gareth Rees)

# 0.40.1.3

## Highlighted Features

* Backport change to Xapian compact script to facilitate change from sysvinit to
  systemd (Sam Pearson, Graeme Porteous)

# 0.40.1.2

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)

# 0.40.1.1

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)

# 0.40.1.0

## Highlighted Features

* Fixes issue loading translated fields when using locales with underscores
  (e.g. `en_RW` or `nl_BE`) (Graeme Porteous)

# 0.40.0.1

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)

# 0.40.0.0

## Highlighted Features

* Improve spacing of pro request navigation folders (Gareth Rees)
* Update daemon templates (Laurent Savaete)
* Fix incorrect crontab PATH setup (Graeme Porteous)
* Add support for Debian 11 Bullseye (Graeme Porteous)
* Add draft icon in the pro dashboard (Lucas Cumsille Montesinos)
* Fix overflow of pro announcement icon on mobile devices (Lucas Cumsille
  Montesinos)
* Use consistent colour for admin interface save buttons (Gareth Rees)
* Remove dependency on Python (Graeme Porteous)
* Use human-friendly URLs to body listings (Gareth Rees)
* Add unsubscribe links to survey mailer (Graeme Porteous)
* Prepare for the Rails 6.1 version (Graeme Porteous)
* Add beta script to redact raw emails (Graeme Porteous)
* Improve phrasing of closed correspondence message (Gareth Rees)
* Prevent blank attributes being saved to translations (Gareth Rees)
* Add citation count to general statistics (Gareth Rees)
* Remove unused followup anchors (Gareth Rees)
* Display the current public body request email when notifying admins of a
  change request (Gareth Rees)
* Fix batch pages breaking due to empty `embargo_duration` value (Gareth Rees,
  Graeme Porteous)
* Add quick links to browse latest requests and responses (Gareth Rees)
* Fix rendering of unsubscribe flash message (Graeme Porteous)
* Allow external utilities to be found within default environment paths (Graeme
  Porteous)
* Make public body notes admin form field larger (Gareth Rees)
* Upgrade to Rails 6 (Graeme Porteous)
* Expire sensitive post redirect tokens after use. Thanks to Sohail Ahmed for
  responsibly disclosing with clear, actionable and thorough reports.
  https://www.linkedin.com/in/sohail-ahmed-755776184/
* Expire session on sensitive user profile changes. Thanks to Sohail Ahmed for
  responsibly disclosing with clear, actionable and thorough reports.
  https://www.linkedin.com/in/sohail-ahmed-755776184/
* Add Rack middleware to handle RangeError (Graeme Porteous)
* Fix PDF request rendering when using wkhtmltopdf 0.11 (Graeme Porteous)
* Fix text encoding and byte sequences errors (Graeme Porteous)
* Show true count of old unclassified requests in admin (Gareth Rees)
* Render newest Citations in request sidebar instead of oldest (Gareth Rees)
* Consistent display to dates and times in the admin (Graeme Porteous)
* Add support for Ubuntu Focal (20.04 LTS) (Gareth Rees)
* Continued code refactoring and improvements (Gareth Rees, Graeme Porteous)
* Dependencies upgrades (Graeme Porteous)

## Highlighted Pro Features

* Add Share by Link feature to allow Pro users to share embargoed request
  privately (Graeme Porteous)

## Upgrade Notes

* This release will be the last to support Ruby 2.5 and 2.6. Please upgrade to
  version 2.7.
* This release will be the last to support PostgreSQL 9.6. While PostgreSQL 10
  and 11 are still supported, due to the OSs we plan to support for the next
  release we would recommend upgrading to version 12 if running Ubuntu Focal,
  or 13 if running Debian Bullseye.
* Support for Ubuntu Bionic (18.04 LTS) will be removed in or after the next
  release.
* Support for Debian 9 Stretch will be removed in or after the next release.
* Support for Debian 10 Buster will be removed in or after the next release.
* We now support "Glass" formatted Xapian databases. We will continue to support
  existing "Chert" formatted databases for as long as possible. You can convert
  your database by either:
  1. Following the guide at https://getting-started-with-xapian.readthedocs.io/en/latest/advanced/admin_notes.html#converting-a-chert-database-to-a-glass-database
  2. Using our `script/destroy-and-rebuild-xapian-index` script to rebuild from
     scratch

  **Note**: both of these methods could take long time depending on the number
  of requests, authorities and users in your database.
* We will remove the `HTML_TO_PDF_COMMAND` configuration variable in the next
  release. If you aren't already using `wkhtmltopdf` please switch and ensure
  the path to this command is include in the `UTILITY_SEARCH_PATH` configuration
  variable. For release 0.40 we only support the wkhtmltopdf v0.11. Support for
  the latest v0.12 version will be added in the next release.
* You might see `git protocol on port 9418 is no longer supported` when
  deploying. Please switch to `https` for any theme repo URLs in your
  `config/general.yml` See: https://github.com/mysociety/alaveteli/pull/6630
* Controller actions now only respond to HTML requests. If your theme includes
  custom actions which respond to JSON or other formats you will need to skip a
  `before_action` callback.
  See: https://github.com/mysociety/alaveteli/blob/6f612bc/app/controllers/general_controller.rb#L12
* Run `bin/rails temp:nullify_empty_embargo_durations` to fix invalid embargo
  values.
* There are some database structure updates so remember to run
  `bin/rails db:migrate`

### Changed Templates

The following templates have been changed. Please update overrides in your theme
to match the new templates.

    app/views/admin/outgoing_messages/snippets/index.html.erb
    app/views/admin_announcements/_form.html.erb
    app/views/admin_censor_rule/_form.html.erb
    app/views/admin_comment/edit.html.erb
    app/views/admin_comment/index.html.erb
    app/views/admin_general/_change_request_summary.html.erb
    app/views/admin_general/index.html.erb
    app/views/admin_general/stats.html.erb
    app/views/admin_holiday_imports/new.html.erb
    app/views/admin_holidays/_form.html.erb
    app/views/admin_incoming_message/bulk_destroy.html.erb
    app/views/admin_outgoing_message/edit.html.erb
    app/views/admin_public_body/_form.html.erb
    app/views/admin_public_body/_locale_fields.html.erb
    app/views/admin_public_body/_one_list.html.erb
    app/views/admin_public_body/import_csv.html.erb
    app/views/admin_public_body/new.html.erb
    app/views/admin_public_body_categories/_form.html.erb
    app/views/admin_public_body_categories/_heading_list.html.erb
    app/views/admin_public_body_categories/index.html.erb
    app/views/admin_public_body_headings/_form.html.erb
    app/views/admin_public_body_headings/new.html.erb
    app/views/admin_request/_some_annotations.html.erb
    app/views/admin_request/_some_requests.html.erb
    app/views/admin_request/edit.html.erb
    app/views/admin_request/show.html.erb
    app/views/admin_spam_addresses/index.html.erb
    app/views/admin_track/_some_tracks.html.erb
    app/views/admin_user/_form.html.erb
    app/views/admin_user/_user_table.html.erb
    app/views/admin_user/edit.html.erb
    app/views/alaveteli_pro/comment/_note.html.erb
    app/views/alaveteli_pro/comment/_suggestions.html.erb
    app/views/alaveteli_pro/followups/_embargoed_form_title.html.erb
    app/views/alaveteli_pro/info_request_batches/_embargo_info.html.erb
    app/views/alaveteli_pro/info_request_batches/_form.html.erb
    app/views/alaveteli_pro/info_requests/_embargo_info.html.erb
    app/views/alaveteli_pro/info_requests/_embargo_note.html.erb
    app/views/alaveteli_pro/info_requests/_sidebar.html.erb
    app/views/alaveteli_pro/pages/marketing_roles/campaigners/_marketing_hero.html.erb
    app/views/alaveteli_pro/pages/marketing_roles/campaigners/features/_time.html.erb
    app/views/alaveteli_pro/pages/marketing_roles/campaigners/how_it_works/_embargoes.html.erb
    app/views/alaveteli_pro/pages/marketing_roles/generic/features/_dashboard.html.erb
    app/views/alaveteli_pro/pages/marketing_roles/generic/features/_time.html.erb
    app/views/alaveteli_pro/pages/marketing_roles/journalists/_marketing_hero.html.erb
    app/views/alaveteli_pro/pages/marketing_roles/journalists/features/_time.html.erb
    app/views/alaveteli_pro/pages/marketing_roles/journalists/how_it_works/_embargoes.html.erb
    app/views/alaveteli_pro/pages/marketing_roles/researchers/_marketing_hero.html.erb
    app/views/alaveteli_pro/pages/marketing_roles/researchers/features/_time.html.erb
    app/views/alaveteli_pro/pages/marketing_roles/researchers/how_it_works/_embargoes.html.erb
    app/views/alaveteli_pro/subscriptions/_cancel_subscription.html.erb
    app/views/alaveteli_pro/subscriptions/_signup_message.html.erb
    app/views/classifications/message.html.erb
    app/views/followups/preview.html.erb
    app/views/general/_responsive_footer.html.erb
    app/views/layouts/default.html.erb
    app/views/notification_mailer/daily_summary.text.erb
    app/views/notification_mailer/info_request_batches/messages/_embargo_expiring.text.erb
    app/views/notification_mailer/info_request_batches/messages/_expire_embargo.text.erb
    app/views/notification_mailer/info_request_batches/messages/_overdue.text.erb
    app/views/notification_mailer/info_request_batches/messages/_very_overdue.text.erb
    app/views/notification_mailer/info_requests/messages/_embargo_expiring.text.erb
    app/views/notification_mailer/info_requests/messages/_expire_embargo.text.erb
    app/views/notification_mailer/info_requests/messages/_overdue.text.erb
    app/views/notification_mailer/info_requests/messages/_very_overdue.text.erb
    app/views/outgoing_messages/delivery_statuses/show.html.erb
    app/views/public_body/_alphabet.html.erb
    app/views/public_body/list.html.erb
    app/views/public_body_change_request_mailer/update_public_body.text.erb
    app/views/reports/new.html.erb
    app/views/request/_after_actions.html.erb
    app/views/request/_incoming_correspondence.html.erb
    app/views/request/_outgoing_correspondence.html.erb
    app/views/request/list.html.erb
    app/views/request/new.html.erb
    app/views/request/request_subtitle/allow_new_responses_from/_nobody.html.erb
    app/views/request/show.html.erb
    app/views/statistics/index.html.erb
    app/views/track_mailer/event_digest.text.erb
    app/views/user/bad_token.html.erb

# 0.39.2.0

## Highlighted Features

* Sanitise RTF to HTML conversion (Gareth Rees)

# 0.39.1.8

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)

# 0.39.1.7

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)

# 0.39.1.6

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)

# 0.39.1.5

## Highlighted Features

* Update survey mailer strings for easier translation (Graeme Porteous)
* Updated translations from Transifex (Graeme Porteous)

# 0.39.1.4

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)

# 0.39.1.3

## Highlighted Features

* Fix broken alert-survey script (Graeme Porteous)

# 0.39.1.2

## Highlighted Features

* Fix broken alert-survey script (Graeme Porteous)
* Updated translations from Transifex (Graeme Porteous)

# 0.39.1.1

## Highlighted Features

* Remove deprecation warnings (Graeme Porteous)
* Dependencies upgrades (Graeme Porteous)

# 0.39.1.0

## Highlighted Features

* Upgrade to Xapian to 1.4.18 (Sam Pearson, Graeme Porteous)
* Add support for Ruby 2.7 (Graeme Porteous)
* Improve refusal identification message (Martin Wright)
* Remove Bing crawl politeness directive (Gareth Rees)
* Add confirmation when deleting a public body (aphel)
* Add mailcatcher to Docker development environment (aphel)
* Update new response reminders subject to include request title (aphel)

## Upgrade Notes

* We now depend on Xapian 1.4.18, please ensure the xapian-tools system package
  has been upgraded to the latest version.
* We now support Ruby 2.7 please consider upgrading or using this when creating
  new installations.

### Changed Templates

The following templates have been changed. Please update overrides in your theme
to match the new templates.

    app/views/admin_public_body/edit.html.erb
    app/views/outgoing_message/snippets/_snippet.html.erb
    app/views/request/_incoming_refusals.html.erb
    app/views/user/banned.html.erb

# 0.39.0.2

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)

# 0.39.0.1

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)

# 0.39.0.0

## Highlighted Features

* Add tool to help challenge FOI refusals (Myfanwy Nixon, Martin Wright, Zarino
  Zappia, Gareth Rees, Graeme Porteous)
  See: https://www.mysociety.org/2021/06/25/a-tool-to-help-challenge-foi-refusals-now-on-whatdotheyknow/
* Add initial support for additional legislations (Graeme Porteous)
* Add legislations reference exemptions detection (Gareth Rees, Graeme Porteous)
* Add post request survey feature (Graeme Porteous)
* Prevent saving of unescaped characters in regexp Censor Rules (Gareth Rees)
* Truncate list of alternative users shown on user profiles (Gareth Rees)
* Allow author to be an optional blog feed attribute (Gareth Rees)
* Handle UTF8 characters in RFC822 attachment subject lines (Gareth Rees)
* Backpaged content tells external search engines not to index it (Gareth Rees)
* Tweak change request button colours in admin interface (Gareth Rees)
* Add Debian Buster support (Graeme Porteous)
* Add ability to translate pagination links (Graeme Porteous)
* Add Docker development environment (Graeme Porteous)
* Update list of world FOI websites (Gareth Rees)
* Dependencies upgrades (Gareth Rees, Graeme Porteous)

## Upgrade Notes

* **IMPORTANT! We no longer support Ruby 2.3 or 2.4** Please upgrade to Ruby 2.6
  See: https://github.com/mysociety/alaveteli/wiki/Migrating-an-existing-Alaveteli-site-from-Ruby-2.3-and-2.4
* The `InfoRequest` method `law_used_human` has been deprecated and will be
  removed in a future release. The new method `legislation` has been supplied
  instead which is a Legislation instance with a `#to_s` method equivalent to
  the original method, e.g. `law_used_human(:full)` can now be replaced with
  `legislation.to_s(:full)`.
* There are some database structure updates so remember to run
  `bundle exec rails db:migrate`

### Changed Templates

The following templates have been changed. Please update overrides in your theme
to match the new templates.

    app/views/admin_general/_admin_navbar.html.erb
    app/views/admin_general/index.html.erb
    app/views/admin_public_body/_one_list.html.erb
    app/views/admin_public_body/_tags.html.erb
    app/views/admin_public_body/show.html.erb
    app/views/admin_public_body_change_requests/edit.html.erb
    app/views/admin_request/_some_requests.html.erb
    app/views/admin_request/_tags.html.erb
    app/views/admin_request/edit.html.erb
    app/views/admin_request/hidden_user_explanation/_personal_correspondence.text.erb
    app/views/admin_request/show.html.erb
    app/views/alaveteli_pro/info_requests/new.html.erb
    app/views/alaveteli_pro/info_requests/preview.html.erb
    app/views/alaveteli_pro/pages/marketing_roles/campaigners/_marketing_hero.html.erb
    app/views/alaveteli_pro/pages/marketing_roles/campaigners/_marketing_testimonials.html.erb
    app/views/citations/new.html.erb
    app/views/followups/_followup.html.erb
    app/views/followups/_form_title.html.erb
    app/views/followups/followup_bad.html.erb
    app/views/followups/new.html.erb
    app/views/general/blog.html.erb
    app/views/notification_mailer/info_requests/messages/_overdue.text.erb
    app/views/notification_mailer/info_requests/messages/_response.text.erb
    app/views/notification_mailer/info_requests/messages/_very_overdue.text.erb
    app/views/notification_mailer/overdue_notification.text.erb
    app/views/notification_mailer/response_notification.text.erb
    app/views/notification_mailer/very_overdue_notification.text.erb
    app/views/outgoing_mailer/initial_request.text.erb
    app/views/projects/dataset/keys/_numeric_key.html.erb
    app/views/projects/projects/_project_nav.html.erb
    app/views/public_body/show.html.erb
    app/views/request/_citations.html.erb
    app/views/request/_form.html.erb
    app/views/request/_incoming_correspondence.html.erb
    app/views/request/_request_sent.html.erb
    app/views/request/_request_subtitle.html.erb
    app/views/request/new.html.erb
    app/views/request/new_bad_contact.html.erb
    app/views/request/preview.html.erb
    app/views/request/request_subtitle/_batch.html.erb
    app/views/request/request_subtitle/_single.html.erb
    app/views/request_mailer/comment_on_alert.text.erb
    app/views/request_mailer/comment_on_alert_plural.text.erb
    app/views/request_mailer/new_response.text.erb
    app/views/request_mailer/not_clarified_alert.text.erb
    app/views/request_mailer/old_unclassified_updated.text.erb
    app/views/request_mailer/overdue_alert.text.erb
    app/views/request_mailer/requires_admin.text.erb
    app/views/request_mailer/stopped_responses.text.erb
    app/views/request_mailer/very_overdue_alert.text.erb
    app/views/user/show.html.erb
    app/views/user/show/_show_same_name_users.html.erb
    app/views/user/sign.html.erb

# 0.38.5.0

## Highlighted Features

* Sanitise RTF to HTML conversion (Gareth Rees)

# 0.38.4.5

## Highlighted Features

* Use SecureRandom when generating tokens.
* This release includes an update to the commonlib submodule - you
  should be warned about this when running `rails-post-deploy`.

# 0.38.4.4

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)

# 0.38.4.3

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)

# 0.38.4.2

## Highlighted Features

* Upgrades to Rails 5.2.5 to resolve missing upstream dependency (Graeme
  Porteous)

# 0.38.4.1

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)

# 0.38.4.0

## Highlighted Features

* Updated translations from Transifex (Gareth Rees)
* Force mail data to have CRLF line endings to fix mail gem upgrade regression
  (Graeme Porteous, Matthew Somerville, Gareth Rees)

## Upgrade Notes

* You can run `bundle exec rake temp:reparse_multipart_incoming_with_unicode` to
  re-parse any incoming messages which may have been affected by
  https://github.com/mysociety/alaveteli/issues/5905.

# 0.38.3.0

## Highlighted Features

* Prevent overflowing of long censor rules in admin interface (Gareth Rees)
* Truncate search queries that are too long (Gareth Rees)
* Remove translation markup from admin interface (Gareth Rees)
* Improve handling of pluralised translations for locales with multiple
  pluralisation rules (Graeme Porteous)
* Allow setting log level through the environment (Gareth Rees)
* Fixes errors when attempting to parse some Outlook emails (Gareth Rees)
* Remove unicode dependency when running later Ruby versions (Graeme Porteous)
* Dependencies upgrades (Graeme Porteous)

# 0.38.2.0

## Highlighted Features

* Fix locale fallback issue (Gareth Rees)
* Fix issue where locale switcher wouldn't update (Graeme Porteous)
* Updated translations from Transifex (Graeme Porteous)
* Dependencies upgrades (Gareth Rees, Graeme Porteous)

## Upgrade Notes

### Changed Templates

The following templates have been changed. Please update overrides in your theme
to match the new templates.

    app/views/alaveteli_pro/account_request/_marketing_batch_features.html.erb
    app/views/alaveteli_pro/pages/marketing_roles/campaigners/_marketing_testimonials.html.erb
    app/views/alaveteli_pro/pages/marketing_roles/journalists/_marketing_testimonials.html.erb
    app/views/alaveteli_pro/pages/marketing_roles/researchers/_marketing_testimonials.html.erb

# 0.38.1.3

## Highlighted Features

* Fix issue with previous hotfix using an unavailable SecureRandom method for
  Ruby versions supported by this Alaveteli series.
* This release includes an update to the commonlib submodule - you
  should be warned about this when running `rails-post-deploy`.

# 0.38.1.2

## Highlighted Features

* Use SecureRandom when generating tokens.
* This release includes an update to the commonlib submodule - you
  should be warned about this when running `rails-post-deploy`.

# 0.38.1.1

## Highlighted Features

* Updated translations from Transifex (Gareth Rees)

# 0.38.1.0

## Highlighted Features

* Fixes i18n string loading for locales with country specific subtags (Graeme
  Porteous)

# 0.38.0.0

## Highlighted Features

* Upgrade to Rails 5.2 (Graeme Porteous)
* Upgrade to Xapian to 1.4.11 (Sam Pearson, Graeme Porteous)
* Dependencies upgrades (Gareth Rees, Graeme Porteous)
* Don't show profile photos of banned users (Gareth Rees)
* Link to change request form when asking users to contact us about request
  email updates (Gareth Rees)
* Configure Google Analytics to anonymise their IP address and disable storing
  browser cookies. (Graeme Porteous)
* Removed New Relic support (Graeme Porteous)
* Fixes encoding issue when viewing attachment as HTML. See related upgrade note
  regarding checking requests/censor rules below (Graeme Porteous, Gareth Rees)
* Fixes and improvements to geoip database download rake task (Graeme Porteous)

## Highlighted Pro Features

* Foundational work on a new "Projects" feature allowing users to collaborate on
  requests and batches together (Gareth Rees, Graeme Porteous)
  See: https://www.mysociety.org/2020/07/24/whatdotheyknow-projects/

## Upgrade Notes

* **IMPORTANT! We now depend on Xapian 1.4**, which means you may need to
  convert your flint database to a chert database prior to upgrading Alaveteli.
  See: https://getting-started-with-xapian.readthedocs.io/en/latest/advanced/admin_notes.html#converting-a-flint-database-to-a-chert-database)
* **IMPORTANT! We no longer support PostgreSQL 9.4**. Please upgrade to 9.6
  before upgrading Alaveteli. See: https://www.postgresql.org/docs/9.6/release-9-6.html
* **NOTE:** This release will be the last to support Ruby 2.3 and 2.4. Please
  consider upgrading to either 2.6. See: https://www.ruby-lang.org/en/news/2020/03/31/ruby-2-6-6-released/
* CoffeeScript support has been dropped. You may find issues when pre-compiling
  assets. If so please delete `./tmp/cache/assets` and try again.
* Run `bundle exec rake temp:identify_broken_binary_censor_rules` to generate
  a list of requests which should be manually checked to ensure censor rules are
  applied correctly.
* The Google Analytics code has been extracted into
  `views/application/_ga_code.html.erb`, and to avoid the GDPR requirement to
  show cookie opt-in notices, now sets cookie-less tracking. Additionally, we
  are instructing Google to anonymise visitors IP address using the
  `anonymizeIp` option. This means that visitors are no longer individually
  profiled. If you wish to continue individually targeting users, you'll need
  to override `app/views/application/_ga_code.html.erb` in your theme and set
  appropriate options.
* There are some database structure updates so remember to run
  `bundle exec rails db:migrate`

### Changed Templates

The following templates have been changed. Please update overrides in your theme
to match the new templates.

    app/views/admin_user/_form.html.erb
    app/views/admin_user/index.html.erb
    app/views/alaveteli_pro/comment/_suggestions.html.erb
    app/views/alaveteli_pro/info_request_batches/_info_request_batch.html.erb
    app/views/alaveteli_pro/info_requests/_after_actions.html.erb
    app/views/alaveteli_pro/info_requests/_embargo_create_form.html.erb
    app/views/alaveteli_pro/info_requests/_embargo_extension_form.html.erb
    app/views/alaveteli_pro/info_requests/_embargo_form.html.erb
    app/views/alaveteli_pro/info_requests/_select_authority_form.html.erb
    app/views/alaveteli_pro/info_requests/_sidebar.html.erb
    app/views/classifications/message.html.erb
    app/views/comment/_single_comment.html.erb
    app/views/comment/_suggestions.html.erb
    app/views/followups/new.html.erb
    app/views/info_request_batch/show.html.erb
    app/views/layouts/default.html.erb
    app/views/public_body/view_email.html.erb
    app/views/request/_after_actions.html.erb
    app/views/request/_bubble.html.erb
    app/views/request/_citations.html.erb
    app/views/request/_correspondence.html.erb
    app/views/request/_describe_state.html.erb
    app/views/request/_incoming_correspondence.html.erb
    app/views/request/_outgoing_correspondence.html.erb
    app/views/request/_request_subtitle.html.erb
    app/views/request/_sidebar.html.erb
    app/views/request/_view_html_prefix.html.erb
    app/views/request/show.html.erb
    app/views/request/show.text.erb
    app/views/request_mailer/requires_admin.text.erb
    app/views/statistics/_people_leaderboard.html.erb
    app/views/track/_tracking_links_simple.html.erb
    app/views/user/_user_listing_single.html.erb
    app/views/user/show/_show_profile.html.erb
    app/views/widgets/show.html.erb

# 0.37.1.4

## Highlighted Features

* Fix missing translations in 0.37.1.3 (Graeme Porteous)

# 0.37.1.3

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)

# 0.37.1.2

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)

# 0.37.1.1

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)

# 0.37.1.0

## Highlighted Features

* Fix broken Ubuntu install steps (Gareth Rees)

## Upgrade Notes

* Remove the cosmic preferences in `/etc/apt/preferences` before installing:

```
Package: *
Pin: release n=cosmic
Pin-Priority: 50
```

# 0.37.0.1

## Highlighted Features

* Updated translations from Transifex (Graeme Porteous)
* Support plans with a yearly billing interval (Gareth Rees)

# 0.37.0.0

## Highlighted Features

* Automatically run `db:seed` on deployment (Gareth Rees)
* Highlight the importance of remembering OTP (Gareth Rees)
* Updated world sites index with new Alaveteli installs (Jen Bramley)
* Fetch MaxMind database weekly (Sam Pearson)
* Link requests to news articles through citations (Graeme Porteous)
* Account for new MaxMind license restrictions (Gareth Rees)
* Fix HTML output in Zip download correspondence extract (Gareth Rees)
* Clean up Censor Rule admin forms (Gareth Rees)
* Improve flow of closing public body change requests (Gareth Rees)
* Fix usage statistics for new installations (Graeme Porteous)

## Highlighted Pro Features

* Respect locale when composing batch request (Gareth Rees)
* Add configurable `STRIPE_TAX_RATE` to correctly calculate gross amounts for
  Pro plans (Gareth Rees)
* Improve handling of failed Stripe payments (Graeme Porteous)
* Add CSV download for batch requests (Graeme Porteous)
* Add targeted Pro marketing pages (Myfanwy Nixon, Martin Wright, Gareth Rees)
* Fix embargoed requests email response notification (Graeme Porteous)

## Upgrade Notes

* Set `STRIPE_TAX_RATE` in `config/general.yml` if you charge for Pro features.
* MaxMind – the providers of the GeoLite2 GeoIP databases – now require a free
  license key to download the databases. You must now add your license key to
  `MAXMIND_LICENSE_KEY` in order to continue using the `GEOIP_DATABASE` setting.
  See https://blog.maxmind.com/2019/12/18/significant-changes-to-accessing-and-using-geolite2-databases/
  for more information.
* There are some database structure updates so remember to run
  `bundle exec rails db:migrate`

### Changed Templates

The following templates have been changed. Please update overrides in your theme
to match the new templates.

    app/views/alaveteli_pro/account_request/index.html.erb
    app/views/alaveteli_pro/info_request_batches/_info_request_batch.html.erb
    app/views/alaveteli_pro/info_requests/_sidebar.html.erb
    app/views/request/_act.html.erb
    app/views/request/_batch.html.erb
    app/views/request/_incoming_correspondence.text.erb
    app/views/request/_sidebar.html.erb
    app/views/request/show.html.erb
    app/views/request_mailer/new_response.text.erb

# 0.36.0.2

## Highlighted Features

* Updated translations from Transifex (Gareth Rees)

# 0.36.0.1

## Highlighted Features

* Updated translations from Transifex (Gareth Rees)

# 0.36.0.0

## Highlighted Features

* Upgrade to Rails 5.1 (Liz Conlan, Graeme Porteous)
* Add the password requirements to change password form (Gareth Rees)
* Fix wording on password reset page (Gareth Rees)
* Add spam addresses controller to admin navigation (Gareth Rees)
* Show improved censor rule help in admin interface (Gareth Rees)
* Show incoming message attachments in admin interface (Gareth Rees)
* Add Facebook link to blog sidebar (Zarino Zappia)
* Fix users updated at timestamps being inadvertently changed by background jobs
  (Graeme Porteous)
* Fixed issue with YAML generated in old Alaveteli versions and stored in
  InfoRequestEvent (Graeme Porteous)

## Highlighted Pro Features

* Support payments using Strong Customer Authentication (Graeme Porteous)
* Add Pro self serve configuration option allowing users to upgrade their
  accounts to Pro and bypass the payment/subscription form (Graeme Porteous)
* Add expired embargoes to weekly metric report (Graeme Porteous)

## Upgrade Notes

* You can run this release with Pro self serve to allow users to upgrade to
  Alaveteli Pro accounts - only applicable if you don't take Pro payments and
  by default it is switched off.

### Changed Templates

    app/views/admin_censor_rule/_form.html.erb
    app/views/admin_censor_rule/index.html.erb
    app/views/admin_general/_admin_navbar.html.erb
    app/views/admin_incoming_message/edit.html.erb
    app/views/admin_request/show.html.erb
    app/views/alaveteli_pro/account_mailer/account_request.text.erb
    app/views/alaveteli_pro/account_request/_account_request_form.html.erb
    app/views/alaveteli_pro/account_request/index.html.erb
    app/views/alaveteli_pro/plans/show.html.erb
    app/views/alaveteli_pro/subscriptions/_add_card.html.erb
    app/views/alaveteli_pro/subscriptions/_card.html.erb
    app/views/alaveteli_pro/subscriptions/index.html.erb
    app/views/comment/_single_comment.html.erb
    app/views/general/blog.html.erb
    app/views/layouts/default.html.erb
    app/views/password_changes/check_email.html.erb
    app/views/password_changes/edit.html.erb
    app/views/request/_incoming_correspondence.html.erb
    app/views/request/_outgoing_correspondence.html.erb

# 0.35.0.0

## Highlighted Features

* This release rolls out Alaveteli Pro Pricing - a way to ask users to support
  your site by paying for access to the advanced Alaveteli Pro features
  (Liz Conlan, Gareth Rees, Graeme Porteous)
* Switch to using the new MaxMind DB data format for geoip lookups. Adds a rake
  task to download the geoip data file (Liz Conlan)
* Add new rake task to create the Stripe webhook endpoint (Liz Conlan)
* Send weekly metrics email to the Pro Admin team (Liz Conlan, Gareth Rees)
* Improve error handling when sending request-related emails (initial request
  mails and followups) - failed messages are captured and a send_error event is
  logged to make it easier for site admins to see what's happened (Nigel Jones)
* Fixed bug where expiring embargoes were not fully removed from batches when
  the related requests reached the publication data (Liz Conlan)
* Send daily webhook digest to the Pro Admin team (Graeme Porteous)
* Improved admin user search feature to also search the users' about me profile
  text (Graeme Porteous)
* Removed support for Ubuntu 16.04 LTS (Xenial Xerus) (Liz Conlan)
* Add support for Ruby 2.6 (Liz Conlan)

## Upgrade Notes

* You can run this release without using the Alaveteli Pro Pricing
  functionality - by default it is switched off.
* This release officially adds support for Ruby 2.6
* We have specified a Stripe API version of `2017-01-27` if you are already
  running Pro with pricing enabled you should consider re-creating the Stripe
  Webhook using the new `bundle exec rails stripe:create_webhook_endpoint` to
  ensure the versions are consistent. Any old Webhooks should then be disabled
  from the Stripe dashboard
* We no longer support PostgreSQL 9.3 or earlier. Please upgrade to 9.4 or above
  before upgrading Alaveteli. See: https://www.postgresql.org/docs/9.4/release-9-4.html
* Run `rails geoip:download_data` to download a fresh copy of the geoip data
  and follow the steps in the output to update your general.yml config
* There are some database structure updates so remember to run
  `bundle exec rails db:migrate`
* We no longer support Ubuntu 16.04 LTS (Xenial Xerus). Please upgrade to Ubuntu
  18.04 LTS (Bionic Beaver) at the earliest opportunity.

### Changed Templates

    app/views/admin_general/_to_do_list.html.erb
    app/views/admin_user/index.html.erb
    app/views/alaveteli_pro/account_request/index.html.erb
    app/views/alaveteli_pro/plans/index.html.erb
    app/views/alaveteli_pro/plans/show.html.erb
    app/views/request/_batch.html.erb
    app/views/request/_correspondence.html.erb
    app/views/request/_sidebar.html.erb

# 0.34.0.1

## Highlighted Features

* Updated translations from Transifex (Liz Conlan, Graeme Porteous)

# 0.34.0.0

## Highlighted Features

* Removed support for Ubuntu 14.04 LTS (Trusty Tahr) (Liz Conlan)
* Dropped support for Ruby 2.0 (Liz Conlan)
* Dropped support for Ruby 2.1 and 2.2 (Liz Conlan)
* Upgrade to Rails 5.0 (Liz Conlan, Graeme Porteous)

## Upgrade Notes

* Update your theme's `lib/alavetelitheme.rb` with
  https://github.com/mysociety/alavetelitheme/commit/e08fbdbb11dd6ede3a5490f0ac6a5f73c1c3b216
* Run `bundle exec rake temp:update_params_yaml` to prevent errors when trying to
  load stored event log params after upgrading to Rails 5.0.
* This version of Rails offers database environment protection. We recommend
  enabling this by running:
  `bundle exec rails db:environment:set RAILS_ENV=production`
* We no longer support Ruby 2.0, 2.1 or 2.2.
* We no longer support Ubuntu 14.04 LTS (Trusty Tahr). Please upgrade to Ubuntu
  16.04 LTS (Xenial Xerus) or Ubuntu 18.04 LTS (Bionic Beaver) at the earliest
  opportunity.
* This will be the last release to support Ubuntu 16.04 LTS (Xenial Xerus)

# 0.33.0.0

## Highlighted Features

* Added support for Ubuntu 18.04 LTS (Bionic Beaver) (Gareth Rees)
* Fix broken display of blank contact authorities (Gareth Rees)
* Fixed a bug in AlaveteliExternalCommand where the full program path was
  not being returned correctly (Laurent Savaete)
* Fixed a bug that meant request urls could unexpectedly change when the request
  is edited if they're in the middle of a numbered sequence (Liz Conlan)
* Fix search.png not being included in precompiled assets (Nigel Jones)
* Drop support for Debian Jessie (Gareth Rees)
* Disable the destroy authority button in the admin interface rather than hiding
  it as that can be confusing with embargoed requests (Liz Conlan)
* Handle missing query param in body search typeahead (Gareth Rees)
* Add experimental ability to deter personal requests (Graeme Porteous)
* Multiple performance refactorings (Graeme Porteous)
* Don't show followup options if the request is closed to new responses
  (Liz Conlan)
* Highlight non-default states of "Prominence" in the admin
  interface (Gareth Rees)
* Fix bug were the header was displayed at the wrong width if the site only had
  one language configured (Martin Wright)
* Show the message from the user on the admin summary page for requests and
  comments which have been flagged as needing administrator attention (Liz Conlan)
* Log an event when a user reports a request and capture the message data
  supplied by the user when they report a request as needing administrator
  attention in the log (Liz Conlan)
* Uses the url_name instead of a numeric id when sending messages between users
  to prevent id guessing (Liz Conlan)
* Reopen closed requests to allow responses from anybody when a new followup
  message is sent, or an admin resends an outgoing message (Liz Conlan)
* Cache the number of incoming messages belonging to an `InfoRequest` to improve
  performance (Graeme Porteous)
* Simplify layout of "Find an authority" page (Zarino Zappia)
* Warn users when their request is getting too long (Zarino Zappia)
* Add a customisable email footer for emails sent to users (Liz Conlan)
* Add one-click unsubscribe to `TrackMailer`-generated email notifications
  (Gareth Rees)
* Use the original subject line when sending an email reply to a
  PublicBodyChangeRequest through the admin interface (Liz Conlan)
* Improve logic for showing contact options when making followups to a request
  (Liz Conlan)
* Add guessing from the subject line of an incoming email in the holding pen
  (Liz Conlan)
* Encourage reporting correspondence through the request page (Gareth Rees)
* Link to parent batch from request page (Zarino Zappia, Gareth Rees)
* Improve guessing from addresses with missing punctuation for incoming email in
  the holding pen (Liz Conlan)
* Improve guessing from malformed addresses for incoming email in the holding
  pen (Gareth Rees)
* Add a `USER_CONTACT_FORM_RECAPTCHA` config setting to show a reCAPTCHA
  on the user-to-user contact form if set to true (defaults to false)
  (Liz Conlan)
* Add a note to the top of the request page when a request thread is closed to
  further correspondence (Liz Conlan)
* Add an option to hide a request containing personal information (Gareth Rees)
* Prevent censor rules from being unintentionally made permanent when admins
  edit outgoing messages. Allow admins to see the unredacted outgoing message
  text on request's admin page and in the associated event log (Liz Conlan)
* Add a `CONTACT_FORM_RECAPTCHA` config setting to show a reCAPTCHA on the
  contact form if set to true (defaults to false). Needs a small code snippet -
  documented in the `general.yml-example` file to be added to the theme's
  contact form for the reCAPTCHA to be displayed correctly (Liz Conlan)
* Added support for Ubuntu 16.04 LTS (Xenial Xerus) (Graeme Porteous)
* Preparation for upgrading to Rails 5 (Graeme Porteous, Liz Conlan, Gareth
  Rees)
* Add missing `gettext:remove_fuzzy_alaveteli_pro` task (Liz Conlan)
* Fix erroneously escaped HTML on admin request pages (Gareth Rees)
* Fix edge-case bug in following requests (Gareth Rees)
* Add experimental "Close and anonymise" user feature (Graeme Porteous)

## Upgrade Notes

* We no longer support Debian Jessie. Please upgrade to Debian Stretch at the
  earliest opportinuity.
* This will be the last release to support Ubuntu 14.04 LTS (Trusty)
* This will be the last release to support Ruby 2.0
* This will be the last release to support Ruby 2.1
* This will be the last release to support Ruby 2.2
* This release officially adds support for Ruby 2.4 and 2.5
* This release temporarily reverts back to the `geoip-database` package from
  `geoip-database-contrib`. See
  https://github.com/mysociety/alaveteli/issues/5040 for details.
* The `hidden_incoming_message` factory has been removed. Use the `:hidden`
  _trait_ instead if you rely on this in theme specs. See
  https://github.com/thoughtbot/factory_bot/blob/v4.10.0/GETTING_STARTED.md#traits
  for more information on traits.
    * Factory: `hidden_incoming_message` Trait: `:hidden`
    * Factory: `defunct_public_body` Trait: `:defunct`
    * Factory: `not_apply_public_body` Trait: `:not_apply`
* `ContactMailer#change_request_message` has been extracted to
  `PublicBodyChangeRequestMailer#add_public_body` and
  `PublicBodyChangeRequestMailer#update_public_body`.
* `UserController#contact` has been extracted to
  `Users::MessagesController#contact`.
* The changes to the way dynamic routes work means that any themes that use
  the `help_general_url` helper will need to pass in `:template` instead of
  `:action`
* This release includes an update to the commonlib submodule - you
  should be warned about this when running `rails-post-deploy`.
* There are some database structure updates so remember to run
  `bundle exec rake db:migrate`

### Changed Templates

    app/views/admin_general/_to_do_list.html.erb
    app/views/admin_holidays/index.html.erb
    app/views/admin_incoming_message/_actions.html.erb
    app/views/admin_outgoing_message/edit.html.erb
    app/views/admin_public_body/_locale_fields.html.erb
    app/views/admin_public_body/edit.html.erb
    app/views/admin_raw_email/show.html.erb
    app/views/admin_request/hidden_user_explanation.text.erb
    app/views/admin_request/show.html.erb
    app/views/admin_user/_user_table.html.erb
    app/views/admin_user/edit.html.erb
    app/views/admin_user/show.html.erb
    app/views/alaveteli_pro/batch_request_authority_searches/_browse.html.erb
    app/views/alaveteli_pro/comment/_suggestions.html.erb
    app/views/alaveteli_pro/info_request_batches/_embargo_form.html.erb
    app/views/alaveteli_pro/info_request_batches/_info_request.html.erb
    app/views/alaveteli_pro/info_requests/_embargo_create_form.html.erb
    app/views/alaveteli_pro/info_requests/_info_request.html.erb
    app/views/alaveteli_pro/info_requests/_sidebar.html.erb
    app/views/comment/_single_comment.html.erb
    app/views/comment/_suggestions.html.erb
    app/views/contact_mailer/add_public_body.text.erb
    app/views/contact_mailer/update_public_body_email.text.erb
    app/views/followups/_followup.html.erb
    app/views/general/_advanced_search_tips.html.erb
    app/views/general/_locale_switcher.html.erb
    app/views/info_request_batch/show.html.erb
    app/views/layouts/contact_mailer.text.erb
    app/views/layouts/outgoing_mailer.text.erb
    app/views/layouts/request_mailer.text.erb
    app/views/layouts/user_mailer.text.erb
    app/views/public_body/_list_sidebar_extra.html.erb
    app/views/public_body/show.html.erb
    app/views/request/_incoming_correspondence.html.erb
    app/views/request/_outgoing_correspondence.html.erb
    app/views/request/_request_subtitle.html.erb
    app/views/request/_sidebar.html.erb
    app/views/request/describe_notices/_not_held.html.erb
    app/views/request/new.html.erb
    app/views/request/select_authority.html.erb
    app/views/request_mailer/comment_on_alert.text.erb
    app/views/request_mailer/comment_on_alert_plural.text.erb
    app/views/request_mailer/new_response.text.erb
    app/views/request_mailer/new_response_reminder_alert.text.erb
    app/views/request_mailer/not_clarified_alert.text.erb
    app/views/request_mailer/very_overdue_alert.text.erb
    app/views/track_mailer/event_digest.text.erb
    app/views/user/contact.html.erb
    app/views/user/show/_show_profile.html.erb

# 0.32.0.2

## Highlighted Features

* Updated translations from Transifex (Liz Conlan)

# 0.32.0.1

## Highlighted Features

* Upgrade Rails to 4.2.11.1 (Gareth Rees, Liz Conlan)

# 0.32.0.0

## Highlighted Features

* Move the user menu and sign up/sign in links from the navigation bar to the
  header to allow space for longer navigation link translations (Martin Wright)
* Better duplicate request detection (Graeme Porteous)
* Strip leading and trailing whitespace when searching for users in the admin
  interface (Gareth Rees)
* Fall back to the theme's standard opengraph logo rather than the example pro
  logo from core if there's no opengraph-pro logo available in the theme
  (Liz Conlan)
* Don't show the pro blank slate message when the user has a saved draft (Graeme
  Porteous)
* Improve the pro blank slate/"Getting started" message (Martin Wright)
* Add message navigation buttons to pro request pages to make it easier to move
  through long request threads (Martin Wright)
* Make the pro sidebar sticky (Martin Wright)
* Improvements to the pro sidebar to make it easier for a pro user to see when
  a private request will be published from the request page (Martin Wright)
* Parse and display incoming email headers in the admin interface (Gareth Rees)
* Don't update the Atom feed timestamp if there are no events (Graeme Porteous)
* Fix padding around delivery status and hidden message containers (Martin
  Wright, Zarino Zappia)
* Fix vertical alignment of follower count for easier theme overrides (Martin
  Wright)
* Avoid drawing border under final attachment in list (Zarino Zappia)
* Better user menu behaviour with long names (Martin Wright)
* Add the ability to collapse the correspondence on the request page (Martin
  Wright)
* Fix clash between the action menu and the sidebar in the mobile view (Martin
  Wright)
* Add missing background colour for "awaiting classification" status message
  (Martin Wright)
* Better HTML encoding on new request and admin email forms (Liz Conlan)
* Add Google Analytics events for clicks for "Related requests" links (Zarino
  Zappia)
* Add support for the `foi_no` tag for authorities so that new requests can
  still be made while making it clearer that they are not obliged by law to
  respond (Liz Conlan)
* Add tooltip prompts and an "Are you sure?" dialogue on save to the admin
  interface when marking a request as "vexatious" or "not_foi" without hiding it
  using the prominence dropdown (Liz Conlan)
* Ability to blacklist known addresses that cannot be replied to (Gareth Rees)
* Ability to customise no-reply address Regexp (Gareth Rees)
* Extend time before closing requests to all responses (Gareth Rees)
* Add a footer to the Admin layout with useful links to alaveteli.org (Gareth
  Rees)
* Add user name spam checking (Gareth Rees)
* Run the full user spam check during signup rather than just checking the
  email domain (Liz Conlan)
* Improve the spam checker code, make it easier to reuse and enable it on the
  sign in page (Graeme Porteous)
* Make it quicker to ban users for spamming in admin interface (Gareth Rees)
* Limit the frequency that `PublicBody#updated_at` gets updated by unrelated
  changes to an associated `InfoRequest` (Gareth Rees)
* Add standard Rails timestamp columns to all tables (Gareth Rees)
* Fix broken migrations introduced in 0.30 (Gareth Rees)
* Destroy embargoes when the attached info request is destroyed (Gareth Rees)
* Fix case sensitivity bug in password reset form (Gareth Rees)
* Rename dangerous Xapian commands (Gareth Rees)
* Improved handling of Xapian indexing failures (Gareth Rees)
* Prioritise direct matches on `PublicBody#name` in search results (Liz Conlan,
  Gareth Rees)
* Fix double encoding of URL params for search (Gareth Rees)
* Log an `InfoRequestEvent` when updating response handling attributes in
  `InfoRequest.stop_new_responses_on_old_requests` (Gareth Rees)
* Show that a request is part of a batch on the request page in the admin
  interface (Gareth Rees)
* Improve batch sending - better checks for whether a batch has finished
  sending, allows batch sending to be resumed if it exits before completion
  (Graeme Porteous)
* Add "Rejected incoming count" do the request page in the admin interface
  (Gareth Rees)
* Highlight non-default states of "Allow new responses from" in the admin
  interface (Gareth Rees)
* Add collapse/expand to request correspondence (Zarino Zappia)
* Fix downloading a Zip of entire request when the request contains a resent
  message (Gareth Rees)
* Add Pro opengraph logo (Martin Wright)
* Create site-wide and user role announcements from within the administrative
  interface (Graeme Porteous)
* Increase minimum password length for new users or updated passwords
  (Graeme Porteous)
* Improve password encryption by switching to bcrypt algorithm, existing
  password hashes will be upgraded when a user signs in (Graeme Porteous)
* Restore translated attributes to Public Body admin view (Gareth Rees)
* Updates the addresses of the OS base boxes in the Vagrantfile
* Various improvements to the test suite (Gareth Rees, Graeme Porteous, Liz Conlan)

## Upgrade Notes

* We've removed the spring preloader so run `bundle exec spring stop` before
  switching away from your current git branch otherwise you might see some odd
  code caching effects (if you're happy managing processes manually, you can
  find and kill the spring processes yourself instead)
* There are some database structure updates so remember to run `bundle exec rake db:migrate`
* Run `bundle exec rake temp:populate_missing_timestamps` to populate the new
  timestamp columns.
* You'll need to reindex your public bodies to benefit from the improved direct
  match results:
  `bundle exec rake reindex:public_bodies verbose="true"`
* Run `bundle exec rake users:update_hashed_password` to improve password
  encryption for existing users. As we don't know the original passwords this
  double encrypts the old SHA1 hash using the bcrypt algorithm.
* The reCAPTCHA config settings have changed, `RECAPTCHA_PUBLIC_KEY` is now
`RECAPTCHA_SITE_KEY` and `RECAPTCHA_PRIVATE_KEY` has changed to `RECAPTCHA_SECRET_KEY`
* The `BLOCK_SPAM_EMAIL_DOMAINS` config setting has been renamed to `BLOCK_SPAM_SIGNUPS` to reflect the change in functionality (it will now also run the full spam checker against the new user data rather than just looking at the email domain)
* The "very old" calculation driven by
  `RESTRICT_NEW_RESPONSES_ON_OLD_REQUESTS_AFTER_MONTHS` has been increased from
  `2 *` to `4 *`. Please check that this config value is acceptable for your
  site's usage profile.
* Add a 256x256 image named `logo-opengraph-pro.png` to
  `YOUR_THEME_ROOT/assets/images`, to be shown next to pages from your site when
  shared on Facebook. You can just duplicate `logo-opengraph.png` if you don't
  have specific Pro branding.
* `InfoRequest.get_last_event` is deprecated and will be removed in 0.33. Please
  use `InfoRequest.last_event`.
* Xapian's `rebuild_index` is now called `destroy_and_rebuild_index`.
* The no-reply address handling can be customised in your theme. You can do this
  in `lib/model_patches.rb` by assigning a `Regexp` of your choice to
  `ReplyToAddressValidator.no_reply_regexp`. e.g.
  `ReplyToAddressValidator.no_reply_regexp = /hello/`. Note that this only acts
  on the local part of an email address (before the `@`) rather than the full
  address.
* A list of addresses that are known to cause problems when replying to them can
  be set by assigning an Array of addresses to
  `ReplyToAddressValidator.invalid_reply_addresses` in `lib/model_patches.rb`.
  e.g: `ReplyToAddressValidator.invalid_reply_addresses = %w(a@example.com)`.
* FactoryGirl is now called FactoryBot so you may need to update your test code
  accordingly.
* We've removed the Foundation gem as we're no longer using it so you will need
  to edit your theme code if you've relied on Foundation for any customisation.
* This release includes an update to the commonlib submodule - you
  should be warned about this when running `rails-post-deploy`.

### Changed Templates

    app/views/admin_general/_admin_navbar.html.erb
    app/views/admin_general/index.html.erb
    app/views/admin_incoming_message/_actions.html.erb
    app/views/admin_public_body/_form.html.erb
    app/views/admin_raw_email/show.html.erb
    app/views/admin_request/edit.html.erb
    app/views/admin_request/hidden_user_explanation.text.erb
    app/views/admin_request/show.html.erb
    app/views/admin_user/_user_table.html.erb
    app/views/admin_user/show.html.erb
    app/views/alaveteli_pro/account_request/index.html.erb
    app/views/alaveteli_pro/batch_request_authority_searches/_add_authority_to_draft_button.html.erb
    app/views/alaveteli_pro/batch_request_authority_searches/_remove_authority_from_draft_button.html.erb
    app/views/alaveteli_pro/batch_request_authority_searches/_search_result.html.erb
    app/views/alaveteli_pro/batch_request_authority_searches/_search_results.html.erb
    app/views/alaveteli_pro/batch_request_authority_searches/index.html.erb
    app/views/alaveteli_pro/dashboard/_no_to_dos.html.erb
    app/views/alaveteli_pro/dashboard/index.html.erb
    app/views/alaveteli_pro/draft_info_request_batches/_summary.html.erb
    app/views/alaveteli_pro/general/_nav_items.html.erb
    app/views/alaveteli_pro/info_request_batches/_embargo_form.html.erb
    app/views/alaveteli_pro/info_request_batches/_embargo_info.html.erb
    app/views/alaveteli_pro/info_request_batches/_info_request_batch.html.erb
    app/views/alaveteli_pro/info_request_batches/_message_preview.html.erb
    app/views/alaveteli_pro/info_requests/_after_actions.html.erb
    app/views/alaveteli_pro/info_requests/_embargo_extension_form.html.erb
    app/views/alaveteli_pro/info_requests/_embargo_form.html.erb
    app/views/alaveteli_pro/info_requests/_embargo_info.html.erb
    app/views/alaveteli_pro/info_requests/_message_preview.html.erb
    app/views/alaveteli_pro/info_requests/_no_requests.html.erb
    app/views/alaveteli_pro/info_requests/_sidebar.html.erb
    app/views/alaveteli_pro/info_requests/index.html.erb
    app/views/alaveteli_pro/plans/index.html.erb
    app/views/alaveteli_pro/plans/show.html.erb
    app/views/alaveteli_pro/subscriptions/index.html.erb
    app/views/api/request_events.atom.builder
    app/views/followups/_followup.html.erb
    app/views/general/_log_in_bar.html.erb
    app/views/general/_opengraph_tags.html.erb
    app/views/general/_popup_banner.html.erb
    app/views/general/_responsive_header.html.erb
    app/views/general/_responsive_stylesheets.html.erb
    app/views/general/_responsive_topnav.html.erb
    app/views/info_request_batch/show.html.erb
    app/views/layouts/admin.html.erb
    app/views/layouts/default.html.erb
    app/views/notification_mailer/info_requests/messages/_very_overdue.text.erb
    app/views/notification_mailer/very_overdue_notification.text.erb
    app/views/public_body/show.html.erb
    app/views/reports/new.html.erb
    app/views/request/_after_actions.html.erb
    app/views/request/_incoming_correspondence.html.erb
    app/views/request/_outgoing_correspondence.html.erb
    app/views/request/_request_subtitle.html.erb
    app/views/request/describe_notices/_waiting_response.html.erb
    app/views/request/describe_notices/_waiting_response_overdue.html.erb
    app/views/request/details.html.erb
    app/views/request/new.html.erb
    app/views/request/show.text.erb
    app/views/request_mailer/very_overdue_alert.text.erb
    app/views/user/_show_user_info.html.erb
    app/views/user/_signup.html.erb
    app/views/user/rate_limited.html.erb
    app/views/user/set_draft_profile_photo.html.erb
    app/views/user/set_profile_about_me.html.erb
    app/views/user/show/_show_profile.html.erb
    app/views/user_profile/about_me/edit.html.erb

# 0.31.0.4

## Highlighted Features

* Updated translations from Transifex (Liz Conlan)

# 0.31.0.3

## Highlighted Features

* Fix broken translation string (Gareth Rees)

# 0.31.0.2

## Highlighted Features

* Remove obsolete pro msgids (Gareth Rees)

# 0.31.0.1

## Highlighted Features

* Updated translations from Transifex (Gareth Rees)

# 0.31.0.0

## Highlighted Features

* Rescue from POP poller timeouts (Graeme Porteous)
* Fixed issue where an attempted password reset with cookies disabled caused a
  redirect loop (Graeme Porteous)
* Improved user drop down positioning (Martin Wright)
* Fixed an issue where selectize was blocking other scripts from running
  (Graeme Porteous)
* Dropped support for Ruby 1.9 (Liz Conlan)
* Default to Ruby 2.x for all install scripts (Liz Conlan)
* Removed support for Debian Wheezy (Liz Conlan)
* Add Debian Stretch support (Louise Crow, Gareth Rees)
* Replace out of support zip gem with rubyzip to address an issue where some
  zip files created by the site may not be openable on Windows PCs (Liz Conlan,
  Graeme Porteous)
* Fix bug in `stats:show` task (Liz Conlan, Gareth Rees)
* Use `.eml` file extension when downloading raw emails through the admin
  interface (Gareth Rees)
* Reduce usage of auto-login links in emails (Gareth Rees)
* Remove rendering of exceptions in admin interface (Gareth Rees)
* Pass through sign-in form if a user is already signed in (Gareth Rees)
* Make the event history table responsive (Miroslav Schlossberg)
* Fix bug that prevented private requests from being published across the whole
  site once the embargo period had expired (Liz Conlan)
* Update format of `robots.txt` for Baidu compatibility (Gareth Rees)
* Removed support for Ubuntu Precise (Louise Crow)
* Remove the use of purge requests to Varnish (Louise Crow)
* Add a temp task to recache any attachments whose content has changed
  (Louise Crow)

## Upgrade Notes

* This release drops support for Ruby 1.9.x. If you are using Ubuntu Trusty you
  will need to install a newer ruby version either using a ruby environment
  manager like [rbenv](https://github.com/rbenv/rbenv#basic-github-checkout) or
  by installing the ruby2.1 (and ruby2.1-dev) or ruby2.3 (and ruby2.3-dev)
  [Ubuntu packages from Brightbox](https://www.brightbox.com/docs/ruby/ubuntu/).
  (If you are setting up a fresh Trusty box using our script, the 2.1 Brightbox
  package is supplied.)

* Please note that this release removes support for Ubuntu Precise as it has
  reached End of Life and will no longer receive security patches. If you are
  running Alaveteli on Ubuntu Precise, you should upgrade your OS to
  Ubuntu Trusty before upgrading to this release. This
  [Ubuntu upgrade guide](https://wiki.ubuntu.com/TrustyTahr/ReleaseNotes#Upgrading_from_Ubuntu_12.04_LTS_or_Ubuntu_13.10)
  can guide you through the process. If you have
  questions about upgrading OS, please don't hesitate to ask on the
  [alaveteli-dev](https://groups.google.com/forum/#!forum/alaveteli-dev) group.

* Please note that this release also removes support for Debian Wheezy as it
  only packages Ruby 1.9.3. If you are running Alaveteli on Debian Wheezy, you
  should upgrade your OS to Debian Jessie before upgrading to this release. This
  [Debian upgrade guide](https://www.debian.org/releases/jessie/amd64/release-notes/ch-upgrading.en.html)
  can guide you through the process. If you have questions about upgrading OS,
  please don't hesitate to ask on the [alaveteli-dev](https://groups.google.com/forum/#!forum/alaveteli-dev) group.

* This release removes the use of purge requests to Varnish. Please make sure
  your site works with `VARNISH_HOST` empty before upgrading.

* There's a new temp task that can be used to recache any attachments whose
  content has slightly changed (e.g. due to an upgrade in the `mail` gem that
  alters e.g the trailing space on attachment bodies). You can run it with
  `bundle exec rake temp:populate_missing_attachment_files` if you're seeing
  `No such file or directory @ rb_sysopen` errors from `foi_attachment.rb`.

* There are some database structure updates so remember to `rake db:migrate`

### Changed Templates

    app/views/admin_general/_to_do_list.html.erb
    app/views/admin_general/index.html.erb
    app/views/admin_raw_email/show.html.erb
    app/views/admin_request/show.html.erb
    app/views/admin_user/show.html.erb
    app/views/alaveteli_pro/account_request/new.html.erb
    app/views/alaveteli_pro/batch_request_authority_searches/index.html.erb
    app/views/alaveteli_pro/dashboard/_projects.html.erb
    app/views/alaveteli_pro/dashboard/index.html.erb
    app/views/alaveteli_pro/general/_log_in_bar_links.html.erb
    app/views/alaveteli_pro/info_request_batches/_embargo_form.html.erb
    app/views/alaveteli_pro/info_request_batches/_embargo_info.html.erb
    app/views/alaveteli_pro/info_request_batches/_form.html.erb
    app/views/alaveteli_pro/info_request_batches/_info_request.html.erb
    app/views/alaveteli_pro/info_requests/_embargo_form.html.erb
    app/views/alaveteli_pro/info_requests/_embargo_info.html.erb
    app/views/alaveteli_pro/info_requests/_form.html.erb
    app/views/alaveteli_pro/info_requests/_info_request.html.erb
    app/views/alaveteli_pro/info_requests/_new_request_advice.html.erb
    app/views/alaveteli_pro/info_requests/_select_authority_form.html.erb
    app/views/alaveteli_pro/info_requests/_sidebar.html.erb
    app/views/alaveteli_pro/info_requests/index.html.erb
    app/views/alaveteli_pro/info_requests/new.html.erb
    app/views/alaveteli_pro/info_requests/preview.html.erb
    app/views/general/_frontpage_bodies_list.html.erb
    app/views/general/_frontpage_requests_list.html.erb
    app/views/general/_log_in_bar.html.erb
    app/views/general/_responsive_footer.html.erb
    app/views/general/exception_caught.html.erb
    app/views/notification_mailer/info_request_batches/messages/_overdue.text.erb
    app/views/notification_mailer/info_request_batches/messages/_very_overdue.text.erb
    app/views/notification_mailer/info_requests/messages/_overdue.text.erb
    app/views/notification_mailer/info_requests/messages/_very_overdue.text.erb
    app/views/outgoing_mailer/_followup_footer.text.erb
    app/views/password_changes/new.html.erb
    app/views/request/_act.html.erb
    app/views/request/_request_listing_single.html.erb
    app/views/request/_request_listing_via_event.html.erb
    app/views/request/_request_sent.html.erb
    app/views/request/_sidebar.html.erb
    app/views/request/details.html.erb
    app/views/request/show.html.erb
    app/views/track/_rss_feed.html.erb
    app/views/user/_signin.html.erb
    app/views/user/_signup.html.erb
    app/views/user/show.html.erb
    app/views/user/sign.html.erb
    app/views/users/sessions/show.html.erb

# 0.30.0.5

## Highlighted Features

* Updated translations from Transifex (Liz Conlan)

# 0.30.0.4

## Highlighted Features

* Updated translations from Transifex (Liz Conlan)

# 0.30.0.3

## Highlighted Features

* Updated translations from Transifex (Liz Conlan)
* New pro strings for translation (Liz Conlan)

# 0.30.0.2

## Highlighted Features

* Added a fix for the holiday imports admin tool (Liz Conlan)

# 0.30.0.1

## Highlighted Features

* Moved `rake temp:set_daily_summary_times` from upgrade notes
  for release 0.29.0.0 to release 0.30.0.0 (Louise Crow)

# 0.30.0.0

## Highlighted Features

* Added some extra margin space to the `#logged_in_bar` when javascript is
  disabled to avoid the user's name from overlapping the 'Sign out' link -
  otherwise if there is enough space to do so, the secondary menu will try to
  float alongside the nav bar content (Liz Conlan)
* Make it clearer to users that they must complete an action when receiving the
  email to remind them to update the status of a request (Gareth Rees)
* Removed non-responsive assets (Gareth Rees)
* Upgrade to Rails 4.2 (Liz Conlan, Gareth Rees)
* Fixed problem where the routing filter doesn't recognise default locales with
  underscores properly (Liz Conlan)
* Added wrapper methods to `AlaveteliLocalization` to be used in preference to
  the underlying `I18n` and `FastGettext` methods, avoiding confusion about
  which should be used and reducing the likelihood of getting hyphenated and
  underscore locale formats mixed up (Liz Conlan)
* Prevent null bytes getting saved to `IncomingMessage` attachment cache
  columns (Gareth Rees)
* Add `:inverse_of` option to ActiveRecord associations to improve performance
  (Gareth Rees)
* Make Vagrant settings configurable through `.vagrant.yml` (Gareth Rees)
* Make sure geoip-database-contrib is installed when installing Alaveteli
  (Gareth Rees)
* Make sure memcached is installed when installing Alaveteli (Gareth Rees)
* Remove front-end caching from delivery status calculation (Gareth Rees)
* Remove unconventional PublicBody database constraints (Gareth Rees,
  Liz Conlan)
* Improve public body data validations (Gareth Rees)
* Increase truncation length of comments on admin page so that its easier to
  spot spam without expanding each comment (Gareth Rees)
* Handle unicode in spam request subject lines (Gareth Rees)
* Improve public body data validation test coverage (Gareth Rees)
* Move some more flash messages to be rendered from partials (Gareth Rees)
* Admin timeline can now show events filtered by type (Louise Crow)
* As promised the `notifications_testers` role as been removed. Access to
  the experimental notification features is now controlled by a feature flag.
* Request numbers in search and list views are now more clearly displayed as
  estimates (Liz Conlan)
* Functionality of 'was clarification' admin button restored (Louise Crow)
* A new method for receiving incoming mail has been introduced. Setting the experimental
  config variable `PRODUCTION_MAILER_RETRIEVER_METHOD` to `pop` and generating
  a daemon from the `poll-for-incoming-debian.example` template will
  cause Alaveteli to poll a mailbox for incoming mail via POP, in addition to
  passively accepting mail piped into the application via `script/mailin` (Louise Crow)
* Only publicly visible requests are now counted in the text for a user search
  result (Louise Crow)
* Similar request IDs are now cached, rather than template partials displaying
  similar requests, in order to make better usage of the cache space (Louise Crow)
* You can now filter users by their role on the admin user list page (Louise Crow)
* Remove the obsolete `admin_level` user attribute (Louise Crow)
* Allow embargoed requests to be displayed separately in the admin interface
  to admins with pro_admin permissions (Louise Crow)
* Add a cookie_passthrough param to ensure that image files in responses can be
  accessed by authorised users on embargoed requests (Louise Crow)
* Add `oink` memory debugging setup. Use `ALAVETELI_USE_OINK=1` to produce
  object allocation debugging output (Louise Crow)

## Upgrade Notes

* This release removes the `admin_level` user attribute. You will need to migrate
  to this release via 0.29.0.0 and follow the instructions in the release notes for
  that release to migrate admin and pro statuses to the role-based system first, in
  order to retain admin status for your admin users.
* Ensure memcached is installed (`sudo apt-get install memcached`) and running
  (`sudo service memcached start`).
* `app/views/track/_track_set.erb` has been renamed to
  `app/views/track/_track_set.html.erb`, so if you've overridden it you will need
  to update the override.
* `app/views/general/_opengraph_tags.erb` has been renamed to
  `app/views/general/_opengraph_tags.html.erb`, so if you've overridden it you
  will need to update the override.
* Run `bundle exec rake temp:populate_last_event_time` after deployment to populate
  the cached `last_event_time` attribute on info_requests, used in the admin interface.
* Run `bundle exec rake temp:remove_notifications_tester_role` to remove the
  notification tester role from the database.
* Use of the `PRODUCTION_MAILER_RETRIEVER_METHOD` config setting is currently
  not recommended.
* Upgrading to Rails 4.2 requires that themes have a new section in their
  `alavetelitheme.rb` file as in:
  https://github.com/mysociety/whatdotheyknow-theme/commit/f99f7fd4538e57c2429ee2301317785c76eb08b0
  For more details, see the [preparatory changes](https://github.com/mysociety/alaveteli/pull/4124/commits)
  and [the upgrade itself](https://github.com/mysociety/alaveteli/pull/4114/commits)
* To start the Rails server from a Vagrant box, you will now need to tell it
  what address to bind to as it now defaults to localhost.
  e.g. `bundle exec rails s -b 0.0.0.0` to bind to all addresses (as before)
  or `bundle exec rails s -b 10.10.10.30` to just use the Vagrantfile address.
* File-type icons have been moved from `images` to `images/content_type`. Please
  ensure any direct use of these uses the new path.
* This release deprecates the use of purge requests to Varnish. Please make sure
  your site works with `VARNISH_HOST` empty - it will be removed as a param in
  the next release.
* Run `bundle exec rake temp:set_daily_summary_times` to set some default
  times for users to receive daily summaries of notifications. This won't have
  any effect on emails for most users until the new notifications system is
  rolled out.
* There are some database structure updates so remember to `rake db:migrate`

### Changed Templates

    app/views/admin_comment/index.html.erb
    app/views/admin_general/index.html.erb
    app/views/admin_general/timeline.html.erb
    app/views/admin_public_body/show.html.erb
    app/views/admin_user/index.html.erb
    app/views/alaveteli_pro/account_mailer/account_request.text.erb
    app/views/alaveteli_pro/account_request/new.html.erb
    app/views/alaveteli_pro/draft_info_request_batches/_draft_info_request_batch.html.erb
    app/views/alaveteli_pro/embargo_mailer/expiring_alert.text.erb
    app/views/alaveteli_pro/info_request_batches/_authority_list.html.erb
    app/views/alaveteli_pro/info_request_batches/_form.html.erb
    app/views/alaveteli_pro/info_request_batches/_info_request_batch.html.erb
    app/views/alaveteli_pro/info_requests/_after_actions.html.erb
    app/views/alaveteli_pro/info_requests/_info_request.html.erb
    app/views/alaveteli_pro/info_requests/_sidebar.html.erb
    app/views/alaveteli_pro/info_requests/preview.html.erb
    app/views/comment/preview.html.erb
    app/views/contact_mailer/update_public_body_email.text.erb
    app/views/followups/preview.html.erb
    app/views/general/_footer.html.erb
    app/views/general/_header.html.erb
    app/views/general/_opengraph_tags.html.erb
    app/views/general/_orglink.html.erb
    app/views/general/_responsive_header.html.erb
    app/views/general/_stylesheet_includes.html.erb
    app/views/general/_topnav.html.erb
    app/views/general/search.html.erb
    app/views/info_request_batch/show.html.erb
    app/views/layouts/default.html.erb
    app/views/layouts/no_chrome.html.erb
    app/views/public_body/_body_listing_single.html.erb
    app/views/public_body/_more_info.html.erb
    app/views/public_body/show.html.erb
    app/views/request/_after_actions.html.erb
    app/views/request/_bubble.html.erb
    app/views/request/_list_results.html.erb
    app/views/request/_outgoing_correspondence.html.erb
    app/views/request/_sidebar.html.erb
    app/views/request/_view_html_stylesheet.html.erb
    app/views/request_mailer/new_response.text.erb
    app/views/track/_track_set.erb
    app/views/user/_user_listing_single.html.erb

# 0.29.0.2

## Highlighted Features

* Updated translations from Transifex (Louise Crow)

# 0.29.0.1

## Highlighted Features

* Fixed problem where the routing filter doesn't recognise default locales with
  underscores properly (Liz Conlan)
* Added wrapper methods to AlaveteliLocalization to be used in preference to the
  underlying I18n and FastGettext methods, avoiding confusion about which should
  be used and reducing the likelihood of getting hyphenated and underscore
  locale formats mixed up (Liz Conlan)

# 0.29.0.0

## Highlighted Features

* Upgrade to Rails 4.1 (Liz Conlan, Gareth Rees)
* Add sample public body headings and categories (Gareth Rees)
* Allow translation of delivery statuses (Gareth Rees)
* Fix stripping Syslog prefix from mail logs (Gareth Rees)
* Fix parsing of Syslog-format mail logs (Gareth Rees)
* Log spam domain signups instead of sending exception notifications
  (Gareth Rees)
* Finer control of anti-spam features (Gareth Rees)
* Fixed bug which redirected people trying to request a change to the email of
  a public body back to the missing body form post sign in (Liz Conlan)
* Tweak wording of bounce reply to make it easier for admins to locate the
  related request (Gareth Rees)
* Fix the layout of the request preview page so that the request body text is
  in line with the heading (Keerti Gautam)
* Add an unknown delivery status for better user experience when we haven't yet
  parsed MTA logs for a recent message (Gareth Rees)
* Switch MTA-specific delivery status to MTA-agnostic delivery status
  (Gareth Rees)
* Prevent deletion of initial outgoing messages through the admin interface
  (Gareth Rees)
* Make it easier to find the "Resend" message button in the admin interface
  (Gareth Rees)
* Install supported version of bundler through Rubygems on Debian Wheezy (Gareth
  Rees)
* Update Czechia country name in `WorldFOIWebsites` (Gareth Rees)
* Prevent null bytes getting saved to `IncomingMessage` cache columns (Gareth
  Rees)
* Add missing erb tags (Sam Smith)
* Introduction of role-based permissions system (Louise Crow)
* Link to the #internal_review section of the `help/unhappy` page instead of
  the UK-specific external link to FOIWiki (Liz Conlan)
* Allow comments to be reported for admin attention (Liz Conlan, Gareth Rees)
* Fix a bug in typeahead search where a search ending in a one or two letter
  word would automatically return zero results (Louise Crow)
* Update the spam scorer to hold lists of suspicious domains (email domains with
  a higher than average chance of being spam) and spam domains (email domains
  we're fairly confident are spam), and prevent spam domains from creating new
  accounts (Liz Conlan)
* Prevent the `/request/search_ahead` page from raising an error if there are
  no query parameters (Liz Conlan)
* Change "Send message" and "Send request" buttons to read "Send and publish" to
  make it clearer that your message is going to be shared via the website (Liz
  Conlan)
* Prevent new request titles from containing line breaks (Liz Conlan)
* Make the `users:stats_by_domain` task report percentages to 2 decimal places
  to avoid the situation where 374 out of 375 appears as 100% (Liz Conlan)
* Make `users:ban_by_domain` send a simpler message to say they've been banned
  rather than helping them work around our spam measures (Liz Conlan)
* A new role `notifications_testers` has been added, this is a temporary role
  to help us test new email configuration options for Alaveteli Professional,
  please don't give this role to any of your users - it may change and/or
  disappear without warning!
* Prevent Vagrant assigning more CPU cores than VirtualBox recognises (Liz
  Conlan)
* Improvements to the `load-sample-data` script to make it possible to run
  without the superuser db permissions and for Rails 4.1 compatibility
  (Liz Conlan)
* Prevent autoresponder emails from authorities resetting the withdrawn status
  on requests (Liz Conlan)
* Fix bug that prevented the categorisation game page from displaying when there
  are no requests (Liz Conlan)
* Switch to Trusty as the preferred OS for Travis CI and use Debian Wheezy as
  the new Vagrant default (Liz Conlan)
* Fix a bug that could cause misdelivered message links in the admin interface
  to appear without any text in the link if the message body contained unicode
  spaces (Liz Conlan)
* Use partial templates to render flash messages containing HTML rather than
  assigning the content directly to flash (Liz Conlan, Steven Day)
* Ensure info_requests are expired when censor rules are added, changed or
  removed (Liz Conlan)
* Fix the select authorities form when Javascript is disabled (Louise Crow)

## Upgrade Notes

* Spring is now used as the application preloader in development mode. No action
  required, but worth being familiar with if you're running Alaveteli in
  development: http://guides.rubyonrails.org/v4.1.16/upgrading_ruby_on_rails.html#spring
* The `COOKIE_STORE_SESSION_SECRET` config item has been removed and replaced
  with `SECRET_KEY_BASE`. You should migrate the original value to the new
  config key.
* Anti-spam feaures can now be enabled independently
  (`BLOCK_RATE_LIMITED_IPS`, `BLOCK_RESTRICTED_COUNTRY_IPS`,
  `BLOCK_SPAM_ABOUT_ME_TEXT`, `BLOCK_SPAM_COMMENTS`, `BLOCK_SPAM_EMAIL_DOMAINS`,
  `BLOCK_SPAM_REQUESTS`) or all at once (`ENABLE_ANTI_SPAM`). Check that your
  configuration is enabling the anti-spam measures that you're expecting.
* `MailServerLog::EximDeliveryStatus` and `MailServerLog::PostfixDeliveryStatus`
  have been deprecated in favour of an MTA-agnostic
  `MailServerLog::DeliveryStatus`. You should run
  `bundle exec rake temp:cache_delivery_status` to convert any cached delivery
  statuses to the new format.
* To migrate admin and pro statuses to the role-based system, you must run
  `bundle exec rake db:seed` and then
  `bundle exec rake temp:migrate_admins_and_pros_to_roles` after deployment.
* There are some database structure updates so remember to `rake db:migrate`
* Run `bundle exec rake temp:remove_line_breaks_from_request_titles` after
  deployment to remove stray line breaks (could effect Atom feeds)
* Run `bundle exec rake temp:generate_request_summaries` after deployment to
  create the new facade models that the Alaveteli Pro dashboard uses to
  display all forms of requests in a unified list.
* Run `bundle exec rake temp:set_use_notifications` after deployment to
  opt all existing requests out of the new notifications feature. This is VERY
  IMPORTANT to run, as without it, existing requests won't trigger any alert
  emails at all.
* The way that flash messages are rendered has changed so if you have overridden
  a template which renders flash (e.g. `<%= flash[:notice] %>`), you will need
  to use the new `<%= render_flash(flash[:notice]) %>` style instead.
* This release deprecates non-responsive stylesheets. Please make sure your site
  works with `RESPONSIVE_STYLING` set to `true`.
* This is likely to be the last release that supports Ruby 1.9.x. We have some
  [notes](https://github.com/mysociety/alaveteli/wiki/Migrating-an-existing-Alaveteli-site-from-ruby-1.8.7) on migrating away from 1.8.7; migrating to
  Ruby 2+ should be a similar process. Debian Jessie and Ubuntu 14.04+ include
  packaged versions of Ruby 2+.


### Changed Templates

    app/views/admin_comment/edit.html.erb
    app/views/admin_general/index.html.erb
    app/views/admin_general/timeline.html.erb
    app/views/admin_outgoing_message/edit.html.erb
    app/views/admin_public_body/show.html.erb
    app/views/admin_public_body_categories/_form.html.erb
    app/views/admin_request/_some_requests.html.erb
    app/views/admin_request/index.html.erb
    app/views/admin_request/show.html.erb
    app/views/admin_user/_form.html.erb
    app/views/admin_user/show.html.erb
    app/views/alaveteli_pro/comment/_suggestions.html.erb
    app/views/alaveteli_pro/dashboard/_activity_list_item.html.erb
    app/views/alaveteli_pro/dashboard/_projects.html.erb
    app/views/alaveteli_pro/dashboard/index.html.erb
    app/views/alaveteli_pro/draft_info_requests/_draft_info_request.html.erb
    app/views/alaveteli_pro/embargo_mailer/expiring_alert.text.erb
    app/views/alaveteli_pro/followups/_embargoed_form_title.html.erb
    app/views/alaveteli_pro/general/_log_in_bar_links.html.erb
    app/views/alaveteli_pro/info_requests/_embargo_info.html.erb
    app/views/alaveteli_pro/info_requests/_info_request.html.erb
    app/views/alaveteli_pro/info_requests/_request_list.html.erb
    app/views/alaveteli_pro/info_requests/_sidebar.html.erb
    app/views/alaveteli_pro/info_requests/new.html.erb
    app/views/alaveteli_pro/info_requests/preview.html.erb
    app/views/alaveteli_pro/public_bodies/_search_result.html.erb
    app/views/comment/_single_comment.html.erb
    app/views/followups/_followup.html.erb
    app/views/followups/preview.html.erb
    app/views/general/_log_in_bar.html.erb
    app/views/general/_nav_items.html.erb
    app/views/general/_responsive_header.html.erb
    app/views/general/_responsive_topnav.html.erb
    app/views/general/_topnav.html.erb
    app/views/layouts/admin.html.erb
    app/views/layouts/default.html.erb
    app/views/layouts/no_chrome.html.erb
    app/views/outgoing_messages/delivery_statuses/show.html.erb
    app/views/public_body/_list_sidebar_extra.html.erb
    app/views/public_body/_more_info.html.erb
    app/views/reports/new.html.erb
    app/views/request/_after_actions.html.erb
    app/views/request/_outgoing_correspondence.html.erb
    app/views/request/_request_filter_form.html.erb
    app/views/request/describe_notices/_error_message.html.erb
    app/views/request/describe_notices/_internal_review.html.erb
    app/views/request/describe_notices/_not_held.html.erb
    app/views/request/describe_notices/_successful.html.erb
    app/views/request/describe_notices/_waiting_response.html.erb
    app/views/request/describe_notices/_waiting_response_overdue.html.erb
    app/views/request/details.html.erb
    app/views/request/new.html.erb
    app/views/request/preview.html.erb
    app/views/request_mailer/stopped_responses.text.erb

# 0.28.0.10

## Highlighted Features

* Updated translations from Transifex (Gareth Rees)

# 0.28.0.9

## Highlighted Features

* Updated translations from Transifex (Liz Conlan)

# 0.28.0.8

## Highlighted Features

* Updated translations from Transifex (Liz Conlan)

# 0.28.0.7

## Highlighted Features

* Fix locale handling bug which prevented locales containing underscores from
  being used as an additional site language (Liz Conlan)

# 0.28.0.6

## Highlighted Features

* Break model constants containing translated text out into new methods in
  TranslatedConstants modules to prevent accidental caching of the default
  locale's translations (Liz Conlan, Gareth Rees)

## Upgrade Notes

* If you have overridden `LAW_USED_READABLE_DATA` in your theme, you will need
  to rewrite this code to override the `law_used_readable_data` class method of
  `InfoRequest::TranslatedConstants` instead

# 0.28.0.5

## Highlighted Features

* Fix bug in `Statistics.by_week_to_today_with_noughts` causing comparisons to
  fail (Gareth Rees)

# 0.28.0.4

## Highlighted Features

* Fix bug causing `MailServerLog#delivery_status` to return an ActiveRecord
  serialized attribute (Gareth Rees)

# 0.28.0.3

## Highlighted Features

* Updated translations from Transifex (Gareth Rees)

# 0.28.0.2

## Highlighted Features

* Fix indexing error when creating batch requests (Louise Crow)

## Upgrade Notes

There are some database structure updates so remember to rake db:migrate

# 0.28.0.1

## Highlighted Features

* Add config for `SECRET_KEY_BASE` (Gareth Rees).

## Upgrade Notes

* Rails 4.0 introduces ActiveSupport::KeyGenerator and uses this as a base from
  which to generate and verify signed cookies (among other things). Generate a
  secret with `bundle exec rake secret` and use this for the value of
  `SECRET_KEY_BASE` in `config/general.yml`.

# 0.28.0.0

## Highlighted Features

* Upgrade to Rails 4.0 (Gareth Rees, Louise Crow, Steve Day, Liz Conlan)
* The test-unit gem has been removed from the project's Gemfile.
  Alaveteli has used RSpec to run tests for a long time, but Test::Unit was
  also available. Due to an incompatibility between the two, and a desire to
  support a single environment, this is no longer the case.

## Upgrade Notes

* This release upgrades Alaveteli to use Rails 4.0. No public-facing API has
  been changed, but if you have custom theme code you may need to update it for
  Rails 4 compatibility. Follow instructions in the official Rails guide (
  http://guides.rubyonrails.org/upgrading_ruby_on_rails.html#upgrading-from-rails-3-2-to-rails-4-0-active-record)
  and review our commits in this release to investigate deprecation warnings.
* You may need to migrate any tests in your theme that were using Test::Unit
  to RSpec.

### Changed Templates

    app/views/admin_general/debug.html.erb
    app/views/admin_public_body_headings/_form.html.erb
    app/views/alaveteli_pro/info_requests/_sidebar.html.erb
    app/views/alaveteli_pro/info_requests/preview.html.erb
    app/views/comment/_comment_form.html.erb
    app/views/comment/preview.html.erb
    app/views/request/describe_state_message.html.erb
    app/views/request/preview.html.erb
    app/views/user/_signup.html.erb

# 0.27.1.2

# Highlighted Features

* Updated translations from Transifex (Gareth Rees)

# 0.27.1.1

# Highlighted Features

* Updated translations from Transifex (Liz Conlan)

# 0.27.1.0

## Highlighted Features

* Always send warnings of possible spam activity – configure blocking of spam
  activity with `ENABLE_ANTI_SPAM` (Gareth Rees)
* Fix downloading request Zips when they're unclassified (Gareth Rees)
* Handle parsing mail server logs when using a smarthost (Gareth Rees)
* Removed a reference to `MySociety::Config` (Caleb Tutty)
* Hide admin navigation items in request PDF download (Gareth Rees)
* Added a set of rake tasks to provide stats on user signups by email domain
  with the option to ban by domain if required (Liz Conlan)
* Added a data export task to help with research (Alex Parsons)
* Add slightly stricter constraints to InfoRequest summaries to prevent really
  short titles like "re" from being used while still allowing acronyms like
  RNIB through - only affects new requests, pre-existing requests which don't
  meet these new requirements will still be treated as valid (Liz Conlan)
* Make the "Show all attachments" and "Show fewer attachments" links on the
  request page translatable (Liz Conlan)

## Upgrade Notes

* The `:redact_idhash` option of `MailServerLog#line` has been replaced by the
  `:redact` option. It will be removed in release 0.29.

### Changed Templates

    app/views/comment/_single_comment.html.erb
    app/views/followups/preview.html.erb
    app/views/general/_log_in_bar.html.erb
    app/views/general/_nav_items.html.erb
    app/views/public_body/_search_ahead.html.erb
    app/views/request/_bubble.html.erb
    app/views/request/_incoming_correspondence.html.erb
    app/views/request/_outgoing_correspondence.html.erb
    app/views/request/_sidebar.html.erb
    app/views/request/select_authority.html.erb
    app/views/user/bad_token.html.erb

# 0.27.0.9

## Highlighted Features

* Updated translations from Transifex (Gareth Rees)

## Upgrade Notes

* This hotfix just includes translation updates.

# 0.27.0.8

## Highlighted Features

* Updated translations from Transifex (Gareth Rees)

## Upgrade Notes

* This hotfix just includes translation updates.

# 0.27.0.7

## Highlighted Features

* Reverts changes in 0.27.0.6 (Louise Crow)

# 0.27.0.6

## Highlighted Features

* Incoming mails with large main body texts no longer raise error in calling
  code, just send exception notification (Louise Crow)

# 0.27.0.5

## Highlighted Features

* Updated translations from Transifex (Gareth Rees)

## Upgrade Notes

* This hotfix just includes translation updates.

# 0.27.0.4

## Highlighted Features

* Fix a bug that meant a Postgres collation that was not compatible with the
  local database encoding could be chosen (Liz Conlan)

# 0.27.0.3

## Highlighted Features
* Added some more documentation on the 0.27.0.0 release (Louise Crow)

# 0.27.0.2

## Highlighted Features
* Made `script/alert-expiring-embargoes` executable (Louise Crow)

# 0.27.0.1

## Highlighted Features
* Added some more documentation on the 0.27.0.0 release (Louise Crow)
* Fixed `rake temp:populate_request_due_dates` to not validate requests
  on saving, or try to populate fields that have already been populated
  (Louise Crow)
* Fixed a typo in the `delete-expired-embargoes` script

# 0.27.0.0

## Highlighted Features
* Time in application time zone is used where appropriate in code, this fixes
  a bug in due date calculation for zones offset from UTC (Louise Crow)
* Prevent long authority names overflowing on statistics page (Gareth Rees)
* Fix css bug which allowed some "visually-hidden" elements to affect page
  length (Liz Conlan)
* Header now contains pull-down menu for user-specific links, which has
  swapped place with the search box (Martin Wright)
* This release rolls out the first implementation of Alaveteli Pro - a service
  for use by journalists and campaigners. Includes ability to embargo requests,
  and dashboard for managing to-do items and requests. This is functionality
  being piloted in the UK and is not yet recommended for use in other locales
  (Steve Day, Martin Wright, Louise Crow)

## Upgrade Notes
* You can run this release without using the Alaveteli Pro functionality - by
  default it is switched off.
* Please update any overridden templates and theme code that reference times and
  dates to reference the local time zone where appropriate. e.g.

  Time.now => Time.zone.now
  Date.today => Date.current
  DateTime.parse => Time.zone.parse

  See https://robots.thoughtbot.com/its-about-time-zones for a description of
  how Rails handles time zones
* To store the significant dates for requests in the database, you must run
  `bundle exec rake temp:populate_request_due_dates` after deployment.
* To store events identifying at what point requests became overdue and very
  overdue, you must run `bundle exec rake temp:backload_overdue_info_request_events`
  and `bundle exec rake temp:backload_very_overdue_info_request_events`.
* This release contains some fairly extensive template changes, including the header
  change mentioned in Highlighted Features. If you're deploying in place (rather
  than using capistrano), you may find you need to run `bundle exec rake
  assets:clean`, `bundle exec rake
  assets:precompile` and restart your app server to fully flush cached old
  templates.
* There are some database structure updates so remember to `rake db:migrate`

### Changed Templates
    app/views/admin_holiday_imports/new.html.erb
    app/views/admin_public_body/edit.html.erb
    app/views/admin_request/edit.html.erb
    app/views/admin_request/show.html.erb
    app/views/comment/_single_comment.html.erb
    app/views/comment/_single_comment.text.erb
    app/views/comment/new.html.erb
    app/views/followups/_followup.html.erb
    app/views/followups/new.html.erb
    app/views/general/_advanced_search_tips.html.erb
    app/views/general/_frontpage_search_box.html.erb
    app/views/general/_responsive_header.html.erb
    app/views/general/_responsive_topnav.html.erb
    app/views/general/blog.html.erb
    app/views/general/search.html.erb
    app/views/info_request_batch/show.html.erb
    app/views/layouts/default.html.erb
    app/views/public_body/_body_listing_single.html.erb
    app/views/request/_after_actions.html.erb
    app/views/request/_bubble.html.erb
    app/views/request/_describe_state.html.erb
    app/views/request/_incoming_correspondence.html.erb
    app/views/request/_incoming_correspondence.text.erb
    app/views/request/_other_describe_state.html.erb
    app/views/request/_outgoing_correspondence.html.erb
    app/views/request/_outgoing_correspondence.text.erb
    app/views/request/_request_sent.html.erb
    app/views/request/_sidebar.html.erb
    app/views/request/_wall_listing.html.erb
    app/views/request/describe_notices/_successful.html.erb
    app/views/request/hidden.html.erb
    app/views/request/new.html.erb
    app/views/request/show.html.erb
    app/views/user/_user_listing_single.html.erb
    app/views/user/banned.html.erb
    app/views/user/rate_limited.html.erb
    app/views/user/show.html.erb
    app/views/widgets/show.html.erb
# 0.26.0.9

## Highlighted Features

* Fix a bug that meant a Postgres collation that was not compatible with the
  local database encoding could be chosen (Liz Conlan)

# 0.26.0.8

## Highlighted Features

* Updated translations from Transifex (Louise Crow)

## Upgrade Notes

* This hotfix just includes translation updates.

# 0.26.0.7

## Highlighted Features

* Fix a bug in the handling of incoming mail with no body, just
  attachments (Louise Crow)

# 0.26.0.6

## Highlighted Features

* Apply text masks and censor rules to attachments when downloading a whole
  request as a Zip file (Louise Crow, Gareth Rees)

## Upgrade Notes

* Check what information may have been released by auditing cached zip
  downloads:
  `bundle exec rake temp:audit_cached_zip_downloads_with_censor_rules`. Save
  this information somewhere to refer back to.
* Clear all cached Zip downloads so that masks and censor rules are applied the
  next time they are accessed:
  `bundle exec rake temp:remove_cached_zip_downloads`.

# 0.26.0.5

## Highlighted Features

* Added an instruction line to the translation source to warn against using
  double quotes for the email name translation string (Liz Conlan)
* Updated translations for Italy and Nepal (Liz Conlan)

## Upgrade Notes

* This hotfix just includes translation updates.

# 0.26.0.4

## Highlighted Features

* Updated translations for Italian locales (Liz Conlan)

## Upgrade Notes

* This hotfix just includes translation updates.

# 0.26.0.3

## Highlighted Features

* Updated translations for Italian translations to fix a bug that prevents
  mail sending from working properly if there are double quotes in the string
  used when constructing to email's to field (Liz Conlan)

## Upgrade Notes

* This hotfix just includes translation updates.

# 0.26.0.2

## Highlighted Features

* Updated translations (Liz Conlan)

## Upgrade Notes

* This hotfix just includes translation updates.

# 0.26.0.1

## Highlighted Features

* Minor tweaks to unify the action bars used on the authority and request pages
  (Martin Wright)
* Added the new action menu to the bottom of the correspondence thread after
  user feedback (Gareth Rees)

## Upgrade Notes

* This hotfix just makes a couple of template and style tweaks. You may need to
  update styles for the authority and request page action bars.

### Changed Templates

    app/views/admin_public_body/edit.html.erb
    app/views/widgets/show.html.erb

# 0.26.0.0

## Highlighted Features

* Moved user actions to an "action menu" on the request pages (Martin Wright,
  Gareth Rees, Liz Conlan)
* Added sorting to admin users list (Gareth Rees)
* Add `required` attribute to select authority form to prevent blank searches
  (Gareth Rees)
* Make spam term checking configurable (Gareth Rees)
* Exclude banned users from graphs and stats tasks (Liz Conlan)
* New statistics page that includes user stats to show top requesters and
  annotators, and hidden  requests. Includes a new event type of "hide" to
  make tracking and reporting on hidden requests much simpler. Need to run
  `rake temp:update_hide_event_type` to set up the data for this feature
  (Henare Degan, Luke Bacon)
* Added task to export last 2 days of requests (`cleanup:spam_requests`)
  (Gareth Rees)
* Added admin comments list page (Gareth Rees)
* Add "banned" label to banned users in admin users list for better visibility
  (Gareth Rees)
* Fix request counts for authorities on the body stats page (Henare Degan)
* Cached mail server log delivery status (Liz Conlan, Gareth Rees)
* Improved display of authority list in search results (Martin Wright)
* Added favicon to `admin`, `no_chrome` and attachment to html layouts
  (Gareth Rees)
* Search for requests made to a tagged set of public authorities (Henare Degan)
* Allow format to be parsed correctly so JSON searches work (Henare Degan)
* Improve styling of request status messages (Martin Wright)
* Stopped HTML Entities being included in emails (Liz Conlan)
* Added support for Ubuntu 14.04 LTS (Trusty Tahr) (Louise Crow)
* Stopped including the original mail in bounce messages to prevent us
  redistributing spam (Louise Crow)
* Added more modern request status icons from the default Alaveteli theme
  (Louise Crow)
* Made search interfaces more consistent (Martin Wright, Louise Crow)
* Added a package to automate updating the geoip databases (Henare Degan)
* New requests are now recorded as virtual pageviews in Google Analytics (Louise Crow)
* Fixed broken table cell markup (Luke Bacon)
* Added an admin link to outgoing correspondence (Gareth Rees)
* Fixed some minor bugs on the admin debug page (Henare Degan)
* Moved Javascript to end of body tag (Louse Crow)
* Improve Public Body import from CSV documentation and page layout (Liz Conlan,
  Gareth Rees)
* Apache and nginx example files now have far-future expiration dates for static assets
  to allow browser-based caching (Louise Crow)
* Improved design of request correspondence boxes (Martin Wright).
* Improved the listing of similar requests in the request page sidebar (Martin
  Wright)
* Added a "Make a Request" call to action to the sidebar of the request pages
  (Martin Wright)
* Fixed some missing markup on request description notices (Sam Smith)
* Improved wording of lists of requests requiring attention on the admin summary
  page (Louise Crow)
* Added strong parameters gem for better mass assignment security (Gareth Rees)
* Added experimental Xapian database replication (Hazel Smith, Louise Crow)
* Request prominence logic more consistent, embargoed requests introduced as an
  Alaveteli Pro feature (Louise Crow)


## Upgrade Notes

* To cache delivery status of existing mail server logs run
  `bundle exec rake temp:cache_delivery_status` after deployment.
* `InfoRequest.last_public_response_clause`,
  `InfoRequest.old_unclassified_params`,
  `InfoRequest.count_old_unclassified`,
  `InfoRequest.get_random_old_unclassified` and
  `InfoRequest.find_old_unclassified` have been removed. Use
  `InfoRequest.where_old_unclassified` and additional ARel query methods where
  necessary.
* You can improve the speed of your site by making sure that far-future expiration dates
  are being set on static assets - see the examples in the example config files (`config/
  httpd.conf-example` and `config/nginx.conf.example`).
* Install the `geoip-database-contrib` package to automatically fetch latest
  geoip databases.
* To update events to use the new 'hide' event type you need to run
  `rake temp:update_hide_event_type`
* If you've added Javascript to overridden view templates, you should wrap it
  in a `content_for :javascript` block. See http://api.rubyonrails.org/v3.2.22/classes/ActionView/Helpers/CaptureHelper.html#method-i-content_for
  for more information.
* If you've overridden models that use `attr_accessible` or `attr_protected`,
  you'll need to update them as per the [strong parameters migration guide]
  (https://github.com/rails/strong_parameters#migration-path-to-rails-4).
* There are some database structure updates so remember to `rake db:migrate`

### Changed Templates

    app/views/admin_general/_admin_navbar.html.erb
    app/views/admin_general/debug.html.erb
    app/views/admin_general/index.html.erb
    app/views/admin_public_body/edit.html.erb
    app/views/admin_public_body/import_csv.html.erb
    app/views/admin_public_body/new.html.erb
    app/views/admin_user/_user_table.html.erb
    app/views/admin_user/index.html.erb
    app/views/comment/_single_comment.html.erb
    app/views/contact_mailer/add_public_body.text.erb
    app/views/contact_mailer/to_admin_message.text.erb
    app/views/contact_mailer/update_public_body_email.text.erb
    app/views/contact_mailer/user_message.text.erb
    app/views/general/_advanced_search_tips.html.erb
    app/views/general/_footer.html.erb
    app/views/general/_frontpage_hero.html.erb
    app/views/general/_localised_datepicker.html.erb
    app/views/general/_new_request.html.erb
    app/views/general/_popup_banner.html.erb
    app/views/general/blog.html.erb
    app/views/general/search.html.erb
    app/views/info_request_batch_mailer/batch_sent.text.erb
    app/views/layouts/admin.html.erb
    app/views/layouts/default.html.erb
    app/views/layouts/no_chrome.html.erb
    app/views/outgoing_mailer/initial_request.text.erb
    app/views/public_body/_body_listing_single.html.erb
    app/views/public_body/_list_sidebar_extra.html.erb
    app/views/public_body/_search_ahead.html.erb
    app/views/public_body/statistics.html.erb
    app/views/public_body/view_email.html.erb
    app/views/public_body/view_email_captcha.html.erb
    app/views/request/_bubble.html.erb
    app/views/request/_incoming_correspondence.html.erb
    app/views/request/_outgoing_correspondence.html.erb
    app/views/request/_request_listing.html.erb
    app/views/request/_sidebar.html.erb
    app/views/request/_view_html_stylesheet.html.erb
    app/views/request/describe_notices/_requires_admin.html.erb
    app/views/request/new.html.erb
    app/views/request/select_authorities.html.erb
    app/views/request/select_authority.html.erb
    app/views/request/show.html.erb
    app/views/request_game/play.html.erb
    app/views/request_mailer/comment_on_alert.text.erb
    app/views/request_mailer/comment_on_alert_plural.text.erb
    app/views/request_mailer/new_response.text.erb
    app/views/request_mailer/new_response_reminder_alert.text.erb
    app/views/request_mailer/not_clarified_alert.text.erb
    app/views/request_mailer/old_unclassified_updated.text.erb
    app/views/request_mailer/overdue_alert.text.erb
    app/views/request_mailer/stopped_responses.text.erb
    app/views/request_mailer/very_overdue_alert.text.erb
    app/views/track_mailer/event_digest.text.erb
    app/views/user/set_crop_profile_photo.html.erb
    app/views/user_mailer/already_registered.text.erb
    app/views/user_mailer/changeemail_already_used.text.erb
    app/views/user_mailer/changeemail_confirm.text.erb
    app/views/user_mailer/confirm_login.text.erb

# Version 0.25.0.15

## Highlighted Features

* Added an IP rate limiter and rate limit signups to 3 per hour per IP if
  `ENABLE_ANTI_SPAM` is configured (Gareth Rees)
* Added a reCAPTCHA to the new request process for users who are not signed in,
  or have not been marked as `confirmed_not_spam`. This is controlled
  independently through `NEW_REQUEST_RECAPTCHA` (Louise Crow, Gareth Rees)
* Allow the additional anti-spam measures to be turned on and off by setting
  `ENABLE_ANTI_SPAM` (Louise Crow)
* Ability to block requests from country-based IP ranges. See
  `RESTRICTED_COUNTRIES` in `config/general.yml-example` for details
  (Louise Crow)
* Requests, about me text and comments are rejected if they match known spam
  patterns (Louise Crow)
* User-supplied links are now `rel=nofollow` (Louise Crow)
* Remove banned users from the search index to prevent them appearing in search
  results (Gareth Rees)

## Upgrade Notes

* Run `bundle exec rake cleanup:reindex_spam_users` to reindex banned users.

# Version 0.25.0.0

## Highlighted Features

* Compress all images to improve PageSpeed (Martin Wright)
* Prevent spam users using the "about me" page to propagate spam (Gareth Rees)
* Format incoming message HTML with `<p>` and `<br>` tags (Liz Conlan)
* Add an interface to calculate transaction stats per user (Gareth Rees)
* Fixed bug in `OutgoingMessage.template_changed` which allowed a new request to
  be submitted without changes to the default text if:
   - the site (theme) overrode the core default text via `default_letter`
   - the authority name contained any characters which were encoded as
     HTMLEntities
   - a global censor rule changed the template text
  Only the first case is known to affect a live site (Liz Conlan)
* There is now the ability to flag a request to have incoming mail rejected at
  SMTP time - requires special configuration at the MTA level. For more information on
  usage, see [the documentation on spam handling](http://alaveteli.org/docs/running/handling_spam/#advanced-feature---rejection-of-incoming-messages-at-the-mta) (Louise Crow)
* The raw email associated with an incoming message can now be downloaded from
  the admin page for that message without having to view the raw email first
  (Louise Crow)
* Improve sharing options on request sidebar (Gareth Rees, Martin Wright)
* Added a library to give a spam score to a user (Gareth Rees)
* Add ARIA landmark roles to improve accessibility (Martin Wright)
* Add an endpoint to view outgoing message mail server logs and display them
  in the request thread (Gareth Rees)
* Prevent the search and list routes from processing non-HTML requests
  (Liz Conlan)
* Add accepted formats to commonly probed routes (Gareth Rees)
* Added a helper and new lib file to standardise click tracking with Google
  Analytics events (Liz Conlan)
* Migrated from using the legacy `ga.js` Google Analytics code to the current
  "universal" `analytics.js` version (Liz Conlan)
* Bug fixes for the graph generation scripts (Liz Conlan)
* Improved DMARC handling (Louise Crow)
* Added a workaround for a compatibility issue with Xapian character encoding
  (Louise Crow)
* Minor accessibility improvements (Martin Wright)
* Add a task to output a CSV of the requests made to the top 20 authorities
  (Nick Jackson)
* Allow local code coverage to be generated by setting `COVERAGE=local` in the
  environment when running rspec (Liz Conlan)
* Refactored `OutgoingMailer` to get "To:", "From:" and "Subject:" from the
  `OutgoingMessage` instance (Gareth Rees)
* Show the delivery status of outgoing messages (Gareth Rees, Zarino Zappia)
* Added a rake task, `themes:check_help_sections` to identify missing help
  templates and sections in themes that are referred to in Alaveteli. Removed
  example help templates from core to `alavetelitheme`. (Louise Crow)
* Added a new config option `ENABLE_ANNOTATIONS` to allow turning off the
  annotations feature (comments on requests) (Steve Day, Gareth Rees)
* Added some early-stage scripts (`script/current-theme`,
  `script/diff-theme-override`) to help with upgrading theme overrides. Both
  have a `-h` option with usage information (Gareth Rees)
* Make it clearer that user's names will be displayed in public (Gareth Rees)
* The holding pen is now hidden by default in the front end interface (Louise Crow)

## Upgrade Notes

* `UserController#set_profile_about_me` has been deprecated. If you have
  overridden it in your theme, you will need to port your customisations to
  `UserProfile::AboutMeController`. You should also update
  `set_profile_about_me` routes to `edit_profile_about_me` (for GET requests)
  and `profile_about_me` (for PUT requests).
* `AboutMeValidator` has been deprecated. The behaviour is now directly included
  in `User`.
* Run `bundle exec rake themes:check_help_sections` to check that your theme
  contains all the necessary help files. The example files have now been moved
  from Alaveteli to the example theme `alavetelitheme`.
* The upgrade of Google Analytics affects any custom GA scripts embedded in
  template pages. You will need to go through your theme customisations to see
  whether or not you are affected. Changes include:
    * There is no longer a `pageTracker` object on the page, you must make your
      calls against `ga` instead
    * Core function calls like `_getTracker` and `_trackEvent` have been
      replaced by newer equivalents
    * The main method of tracking page views has changed from
      `pageTracker._trackPageView()` to `ga('send', 'pageview')`
    * The main method of sending tracking events has changed from
       `pageTracker._trackEvent(category, action)` to
       `ga('send', 'event', category, action)`
  Full information on how to check and adjust for these changes is available
  [in Google's migration guide](https://developers.google.com/analytics/devguides/collection/upgrade/#upgrade-guides)
* There are some database structure updates so remember to `rake db:migrate`
* This release includes an update to the commonlib submodule - you
  should be warned about this when running `rails-post-deploy`.

## Changed Templates

The following templates have been changed. Please update overrides in your theme
to match the new templates.

    app/views/admin_censor_rule/_show.html.erb
    app/views/admin_censor_rule/edit.html.erb
    app/views/admin_holidays/_edit_form.html.erb
    app/views/admin_incoming_message/_actions.html.erb
    app/views/admin_incoming_message/bulk_destroy.html.erb
    app/views/admin_outgoing_message/edit.html.erb
    app/views/admin_public_body_categories/edit.html.erb
    app/views/admin_public_body_headings/edit.html.erb
    app/views/admin_raw_email/show.html.erb
    app/views/admin_request/edit.html.erb
    app/views/admin_request/show.html.erb
    app/views/admin_spam_addresses/index.html.erb
    app/views/admin_track/_some_tracks.html.erb
    app/views/admin_user/_form.html.erb
    app/views/admin_user/show.html.erb
    app/views/comment/_single_comment.html.erb
    app/views/followups/_followup.html.erb
    app/views/followups/new.html.erb
    app/views/followups/preview.html.erb
    app/views/general/_advanced_search_tips.html.erb
    app/views/general/_footer.html.erb
    app/views/general/_frontpage_how_it_works.html.erb
    app/views/general/_frontpage_search_box.html.erb
    app/views/general/_header.html.erb
    app/views/general/_responsive_footer.html.erb
    app/views/general/_responsive_header.html.erb
    app/views/general/_responsive_topnav.html.erb
    app/views/general/_topnav.html.erb
    app/views/general/blog.html.erb
    app/views/general/exception_caught.html.erb
    app/views/general/search.html.erb
    app/views/help/_sidebar.html.erb
    app/views/help/_why_they_should_reply_by_email.html.erb
    app/views/help/about.html.erb
    app/views/help/alaveteli.html.erb
    app/views/help/api.html.erb
    app/views/help/contact.html.erb
    app/views/help/credits.html.erb
    app/views/help/officers.html.erb
    app/views/help/privacy.html.erb
    app/views/help/requesting.html.erb
    app/views/help/unhappy.html.erb
    app/views/info_request_batch/_batch_sent.html.erb
    app/views/layouts/default.html.erb
    app/views/one_time_passwords/show.html.erb
    app/views/public_body/_list_sidebar_extra.html.erb
    app/views/public_body/list.html.erb
    app/views/public_body/show.html.erb
    app/views/request/_act.html.erb
    app/views/request/_after_actions.html.erb
    app/views/request/_outgoing_correspondence.html.erb
    app/views/request/_request_sent.html.erb
    app/views/request/_sidebar.html.erb
    app/views/request/_wall_listing.html.erb
    app/views/request/describe_notices/_internal_review.html.erb
    app/views/request/describe_notices/_not_held.html.erb
    app/views/request/describe_notices/_successful.html.erb
    app/views/request/details.html.erb
    app/views/request/new.html.erb
    app/views/request/preview.html.erb
    app/views/request/select_authority.html.erb
    app/views/request/show.html.erb
    app/views/request_game/play.html.erb
    app/views/request_mailer/requires_admin.text.erb
    app/views/user/_show_user_info.html.erb
    app/views/user/_signup.html.erb
    app/views/user/_user_listing_single.html.erb
    app/views/user/banned.html.erb
    app/views/user/contact.html.erb
    app/views/user/no_cookies.html.erb
    app/views/user/river.html.erb
    app/views/user/set_draft_profile_photo.html.erb
    app/views/user/show.html.erb
    app/views/user/wall.html.erb
    app/views/widgets/show.html.erb

# Version 0.24.1.14

## Highlighted Features

* Use SecureRandom when generating tokens.
* This release includes an update to the commonlib submodule - you
  should be warned about this when running `rails-post-deploy`.

# Version 0.24.1.1 - 0.24.1.13

See: https://github.com/mysociety/alaveteli/compare/0.24.1.1...0.24.1.13

# Version 0.24.1.0

## Highlighted Features

 * Removed many cases of dynamic string composition, making Alaveteli easier to
   localise (Liz Conlan, Louise Crow).

## Upgrade Notes

 * Please update any overridden templates in the list below so that the phrases in
   them will be translated correctly.


### Changed Templates

The following templates have been changed. Please update overrides in your theme
to match the new templates.

    app/views/comment/_single_comment.html.erb
    app/views/comment/new.html.erb
    app/views/contact_mailer/to_admin_message.text.erb
    app/views/followups/new.html.erb
    app/views/public_body/_body_listing_single.html.erb
    app/views/public_body/view_email.html.erb
    app/views/request/new_bad_contact.html.erb
    app/views/request/show.html.erb
    app/views/request/similar.html.erb
    app/views/request/upload_response.html.erb
    app/views/request_mailer/requires_admin.text.erb
    app/views/user/show.html.erb
    app/views/user/sign.html.erb
    app/views/user/wrong_user_unknown_email.html.erb

# Version 0.24.0.0

## Highlighted Features

* Stopped enforcing line lengths in plain text emails for a better experience
  when using small screen clients such as mobile phones (Liz Conlan)
* Added Google Analytics tracking code to log an event when a widget button
  is clicked (Liz Conlan)
* Fix crash when neither Geoip nor Gaze are configured (Alfonso Cora)
* Added a system of checkboxes to allow admins to delete multiple incoming
  messages (ie spam) that are associated with a request (Liz Conlan)
* Added a new cron job to run the holding pen cleanup task once a week.
  (Liz Conlan)
* Improved the holiday reminder email that gets sent to site admins once a year
  (Liz Conlan)
* Extracted `ResponseController#show_response` in to several actions in a new
  `FollowupsController` (Liz Conlan, Gareth Rees)
* Added links to [AskTheEU](http://www.asktheeu.org) from Alaveteli sites
  installed in an EU country (Gareth Rees)
* Stopped generating code coverage reports locally. You can still view code
  coverage reports on https://coveralls.io/github/mysociety/alaveteli
  (Gareth Rees)
* Added `OutgoingMessage::Template` module and extracted templates to classes
  in this module (Gareth Rees)
* Added some experimental methods for sending requests to an external reviewer
  (Gareth Rees)
* Added some experimental methods for retrieving exim mail server logs for a
  specific `OutgoingMessage` (Gareth Rees)
* Improved the organisation of the items in the admin nav bar (Gareth Rees)
* Global and Public Body censor rules can now be managed through the admin UI
  (Gareth Rees)
* Added non-destructive methods to apply censor rules and text masks (Gareth
  Rees).
* Improve handling of long translations in logged in nav (Zarino Zappia)
* Better support for setting up a thin cluster (Liz Conlan)
* Added onscreen instructions to the Vagrant box (Liz Conlan)
* The UK-specific `SPECIAL_REPLY_VERY_LATE_AFTER_DAYS` has been removed. See
  https://github.com/mysociety/whatdotheyknow-theme/pull/287 for how we've
  re-implemented this in WhatDoTheyKnow.
* Stop outgoing messages being displayed with forced line breaks (Liz Conlan).
* Reduce risk of duplicate request urls (Liz Conlan).
* Better image for pages when shared on Facebook (Zarino Zappia)
* Official support added for ruby 2.1.5 and 2.3.0 (Louise Crow)
* Ported the graph generation shell scripts to Ruby (Liz Conlan)
* Official support added for Debian Jessie (Liz Conlan)
* Improved some translation strings and added some missing wrappers (Gareth
  Rees)
* Deprecated some UK-specific code (Gareth Rees)
* Improve speed of the 'old unclassified' requests query by adding a cached
  field to InfoRequest to keep track of when the last public response was
  made (Liz Conlan).
* Improved error messages in `script/switch-theme.rb` (Zarino Zappia)

## Upgrade Notes

* The following methods have been replaced:
  * `CensorRule#apply_to_text!`: `CensorRule#apply_to_text`
  * `CensorRule#apply_to_binary!`: `CensorRule#apply_to_binary`
  * `IncomingMessage#apply_masks!`: `IncomingMessage#apply_masks`
  * `InfoRequest#apply_censor_rules_to_text!`: `InfoRequest#apply_censor_rules_to_text`
  * `InfoRequest#apply_censor_rules_to_binary!`: `InfoRequest#apply_censor_rules_to_binary`
  * `AlaveteliTextMasker#apply_masks!`: `AlaveteliTextMasker#apply_masks`
  * `AlaveteliTextMasker#apply_pdf_masks!`: `AlaveteliTextMasker#apply_pdf_masks`
  * `AlaveteliTextMasker#apply_binary_masks!`: `AlaveteliTextMasker#apply_binary_masks`
  * `AlaveteliTextMasker#apply_text_masks!`: `AlaveteliTextMasker#apply_text_masks`

  Note that you will need to assign the return value from the new methods, e.g:

```diff
- censor_rule.apply_to_text!(text)
+ censored_text = censor_rule.apply_to_text(text)
```

* To switch to running multiple thin servers with nginx:
  * stop the running processes using `service alaveteli stop`
  * regenerate your SysVinit daemon file using the instructions at:
    [http://alaveteli.org/docs/installing/manual_install/#thin](http://alaveteli.org/docs/installing/manual_install/#thin) (but don't restart the site yet!)
  * Edit the upstream alaveteli directive in your `/etc/nginx/sites-available/alaveteli_https`
    (or `/etc/nginx/sites-available/alaveteli` if you are not running your site over SSL) file
    as per [http://alaveteli.org/docs/installing/manual_install/#running-over-ssl](http://alaveteli.org/docs/installing/manual_install/#running-over-ssl) so that nginx knows how to use
    the extra server processes
  * restart your site with `service alaveteli start`
* There's been a minor change to `config/sysvinit-passenger.example`. You should
  regenerate this file: http://alaveteli.org/docs/installing/manual_install/#passenger
* Add a 256x256 image named `logo-opengraph.png` to
  `YOUR_THEME_ROOT/assets/images`, to be shown next to pages from your site when
  shared on Facebook.
* The crontab needs to be regenerated to include the new modifications:
  http://alaveteli.org/docs/installing/manual_install/#generate-crontab
* 5af81d905 includes a migration that runs over all info requests in the
  database. This might take some time, so you should ideally **schedule this
  outside of busy periods**.

### Changed Templates

The following templates have been changed. Please update overrides in your theme
to match the new templates.

    app/views/admin_censor_rule/_form.html.erb
    app/views/admin_censor_rule/_show.html.erb
    app/views/admin_censor_rule/edit.html.erb
    app/views/admin_censor_rule/new.html.erb
    app/views/admin_general/_admin_navbar.html.erb
    app/views/admin_general/stats.html.erb
    app/views/admin_public_body/show.html.erb
    app/views/admin_request/show.html.erb
    app/views/comment/new.html.erb
    app/views/comment/preview.html.erb
    app/views/general/_responsive_footer.html.erb
    app/views/help/unhappy.html.erb
    app/views/info_request_batch/show.html.erb
    app/views/layouts/contact_mailer.text.erb
    app/views/layouts/default.html.erb
    app/views/layouts/outgoing_mailer.text.erb
    app/views/layouts/request_mailer.text.erb
    app/views/layouts/user_mailer.text.erb
    app/views/outgoing_mailer/_followup_footer.text.erb
    app/views/public_body/_body_listing_single.html.erb
    app/views/public_body/_list_sidebar_extra.html.erb
    app/views/public_body/list.html.erb
    app/views/public_body/show.html.erb
    app/views/public_body/statistics.html.erb
    app/views/public_body/view_email.html.erb
    app/views/public_body_change_requests/new.html.erb
    app/views/reports/new.html.erb
    app/views/request/_after_actions.html.erb
    app/views/request/_followup.html.erb
    app/views/request/_hidden_correspondence.html.erb
    app/views/request/_hidden_correspondence.text.erb
    app/views/request/_incoming_correspondence.html.erb
    app/views/request/_other_describe_state.html.erb
    app/views/request/_outgoing_correspondence.html.erb
    app/views/request/_request_sent.html.erb
    app/views/request/_restricted_correspondence.html.erb
    app/views/request/_sidebar.html.erb
    app/views/request/_sidebar_request_listing.html.erb
    app/views/request/batch_not_allowed.html.erb
    app/views/request/describe_state_message.html.erb
    app/views/request/details.html.erb
    app/views/request/followup_bad.html.erb
    app/views/request/followup_preview.html.erb
    app/views/request/hidden.html.erb
    app/views/request/new.html.erb
    app/views/request/preview.html.erb
    app/views/request/select_authority.html.erb
    app/views/request/show.html.erb
    app/views/request/show.text.erb
    app/views/request/show_response.html.erb
    app/views/request/similar.html.erb
    app/views/request/upload_response.html.erb
    app/views/request_mailer/overdue_alert.text.erb
    app/views/request_mailer/very_overdue_alert.text.erb
    app/views/track/_tracking_links.html.erb
    app/views/track_mailer/event_digest.text.erb
    app/views/user/_change_receive_email.html.erb
    app/views/user/_signin.html.erb
    app/views/user/_signup.html.erb
    app/views/user/_user_listing_single.html.erb
    app/views/user/rate_limited.html.erb
    app/views/user/set_profile_about_me.html.erb
    app/views/user/show.html.erb
    app/views/user/sign.html.erb
    app/views/user/signchangeemail.html.erb
    app/views/user/signchangepassword.html.erb
    app/views/user/signchangepassword_confirm.html.erb
    app/views/user/signchangepassword_send_confirm.html.erb
    app/views/user/wall.html.erb
    app/views/user/wrong_user.html.erb
    app/views/user_mailer/confirm_login.text.erb
    app/views/widgets/show.html.erb

# Version 0.23.2.8

## Highlighted Features

* Use SecureRandom when generating tokens.
* This release includes an update to the commonlib submodule - you
  should be warned about this when running `rails-post-deploy`.

# Version 0.23.2.1 - 0.23.2.7

See: https://github.com/mysociety/alaveteli/compare/0.23.2.1...0.23.2.7

# Version 0.23.2.0

## Highlighted Features

* Improve speed of the 'old unclassified' requests query by adding a cached
  field to InfoRequest to keep track of when the last public response was made (Liz Conlan).

## Upgrade Notes

* There are a couple of database structure updates so remember to rake db:migrate

# Version 0.23.1.0

## Highlighted Features

* Remove blocks of spaces in translation strings (Louise Crow).

## Upgrade Notes

* There should be no action necessary.

# Version 0.23

## Highlighted Features

* Various major design and markup improvements to the layout, home page and
  request page (Martin Wright).
* Adds basic opt-in two factor authentication. Enable it globally with
  `ENABLE_TWO_FACTOR_AUTH` (Gareth Rees).
* Fixes a bug which caused request titles to be HTML escaped twice
  when setting up a new request track while not logged in (Liz Conlan).
* Extracted UserController#signchangepassword to PasswordChangesController
  (Gareth Rees).
* Added configuration for `RESTRICT_NEW_RESPONSES_ON_OLD_REQUESTS_AFTER_MONTHS`.
  (Gareth Rees).
* Performance improvements when finding sibling info request events (Gareth
  Rees).
* Increased the maximum length of a track query and added a warning if
  this new limit is exceeded (Liz Conlan).
* Refactor of `InfoRequest` (Liz Conlan).
* Improved placeholder logo (Zarino Zappia).
* Improve mobile layout on authority list page (Martin Wright).
* Improve handling of associated records when destroying parents (Liz Conlan).
* Major refactoring of `InfoRequest#receive` (Gareth Rees).
* Santitze invalid UTF-8 in mail server logs while processing them (Steven Day,
  Gareth Rees).
* Fixes for several edge case bugs (Liz Conlan).
* Add more classes to markup to make style customisation easier (Martin Wright).
* Adds reCAPTCHA to the public authority change request form if there is no
  logged in user (Gareth Rees).
* Rename #follow_box to #track-request to prevent add blockers hiding the
  button allowing users to follow a request (Martin Wright).
* Improved handling of invalid UTF-8 attachment text (Louise Crow).
* Add domain to exception notification subject line (Gareth Rees).
* Fixes incorrectly updating `url_name` when a banned user record is updated
  (Gareth Rees).
* Definition lists are now easier to read and follow, greatly improves help
  pages (Martin Wright).
* The sorting on PublicBodyController#list now uses `COLLATE` to sort in the
  correct order for a locale if a collation is available for the language. See
  http://alaveteli.org/docs/developers/i18n/#internationalised-sorting for
  adding collations. This requires PostgreSQL >= 9.1.12. (Gareth Rees)
* The new widget template can now be translated (Gareth Rees).
* Improved locale switcher markup and code (Martin Wright, Gareth Rees).
* OpenGraph markup added to improve the appearance of Alaveteli links on social
  media (Owen Blacker).
* Request graph cron job no longer errors if there are no requests in a
  particular state (Petter Reinholdtsen).
* Refactoring of user controller for shorter methods and clearer syntax (Caleb
  Tutty)
* New rake task stats:list_hidden for printing a list of requests with hidden
  material (Louise Crow).
* Rspec is upgraded to version 3, and specs have been upgraded to modern
  syntax (Louise Crow).
* Standard filters and parameter whitelisting added to admin controllers
  (James McKinney, Louise Crow)
* Alaveteli now uses a local GeoIP database by default to find the country for
  HTTP requests (and tell users if there is an Alaveteli in their country),
  rather than the mySociety Gaze service. This should improve performance and
  reliability (Ian Chard).
* The 'Return-Path' header for mails from users is now set to an email address on
  the Alaveteli domain so that SPF checks should pass (Louise Crow).
* **Debian Squeeze is no longer supported as an OS to run Alaveteli on.** It is
  end-of-life in Feb 2016 and only packages Ruby 1.8.

## Upgrade Notes

* **Version 0.23 does not support Ruby 1.8.7.**

* If you are running Alaveteli on Debian Squeeze, you should upgrade your OS to
  Debian Wheezy before upgrading to this release. This
  [Debian upgrade guide](https://www.debian.org/releases/oldstable/amd64/release-notes/ch-upgrading)
  can guide you through the process. If you have
  questions about upgrading OS, please don't hesitate to ask on the
  [alaveteli-dev](https://groups.google.com/forum/#!forum/alaveteli-dev) group.
  If you're not ready to upgrade to Wheezy, you can still upgrade Alaveteli if
  you install Ruby 1.9 or 2.0 yourself, but be aware that we will no longer be
  testing package installation on Squeeze and that OS security updates will no
  longer be produced by Debian after Feb 2016.
* The install script `site-specific-install.sh` sets the default ruby to 1.9. You
  can do this manually with the same commands https://github.com/mysociety/alaveteli/commit/82e9593f7a95ec23d6aa893fd43bdfb8a10575c3
* If you are running Debian Wheezy, install poppler-utils from wheezy-backports:
  https://github.com/mysociety/alaveteli/commit/ac05def6383165a93c7564d7a692a1422f1b615b
* This release adds `geoip-database` to the list of required packages. You can
  install it with `sudo apt-get install geoip-database`. If you don't want to
  or can't use a local GeoIP database, set `GEOIP_DATABASE' to an empty string in
  `config/general.yml`.
* Make sure that your 'blackhole email address' is configured to be
  discarded by your MTA - see our [postfix](
  http://alaveteli.org/docs/installing/email/#discard-unwanted-incoming-email)
  and [exim](http://alaveteli.org/docs/installing/email/#discard-unwanted-incoming-email-1)
  setup documentation.
* This release introduces a new default homepage - if you want to keep your existing
  homepage layout, copy the old homepage templates to your theme before upgrading and
  check that you have translations for them in your `theme-locale` directory.
* `UserController#signchangepassword` has been deprecated and password changing
  moved to a separate controller, `PasswordChangesController`. If you still need
  the old action, add the following route to your theme's
  `lib/config/custom_routes.rb`:

    match '/profile/change_password' => 'user#signchangepassword',
          :as => :signchangepassword

  If you do this, you'll also need to change any url helpers from `new_password_change_path`
  to `signchangepassword_path`.
* This release takes the first steps to deprecate the `link_button_green` class, which
  will be removed in a future release. We've added contextually relevant
  classes to these elements. Please update your themes to ensure you're
  no longer using `link_button_green` for styling.
* The `InfoRequest` methods `law_used_short`, `law_used_act` and `law_used_with_a`
  have been deprecated and will be removed in a future release. The new method
  `law_used_human` has been supplied instead which takes a key to access the
  equivalent information of the original methods, e.g. `law_used_human(:full)`,
  `law_used_human(:short)` etc. As the `law_used_with_a` functionality does not
  appear to be in use, if you do still need this functionality in future you
  may need to override the `LAW_USED_READABLE_DATA` hash to ensure it has a
  `:with_a` key value pair for each law you are supporting before calling
  `law_used_human(:with_a)`.
* Please upgrade the syntax in any theme specs you have to be compatible with
  rspec 3. Useful resources:
  * https://relishapp.com/rspec/docs/upgrade
  * http://yujinakayama.me/transpec/
* There are a couple of database structure updates so remember to `rake db:migrate`
* This release includes an update to the commonlib submodule - you
  should be warned about this when running rails-post-deploy.


### Changed Templates

The following templates have been changed. Please update overrides in your theme
to match the new templates.


    app/views/admin_public_body/_locale_fields.html.erb
    app/views/admin_public_body/edit.html.erb
    app/views/admin_public_body_categories/_form.html.erb
    app/views/admin_public_body_categories/_locale_fields.html.erb
    app/views/admin_public_body_categories/edit.html.erb
    app/views/admin_public_body_categories/new.html.erb
    app/views/admin_public_body_headings/_form.html.erb
    app/views/admin_public_body_headings/_locale_fields.html.erb
    app/views/admin_public_body_headings/edit.html.erb
    app/views/admin_public_body_headings/new.html.erb
    app/views/admin_request/edit.html.erb
    app/views/admin_request/show.html.erb
    app/views/general/_advanced_search_tips.html.erb
    app/views/general/_footer.html.erb
    app/views/general/_frontpage_bodies_list.html.erb
    app/views/general/_frontpage_intro_sentence.html.erb
    app/views/general/_frontpage_new_request.html.erb
    app/views/general/_frontpage_requests_list.html.erb
    app/views/general/_frontpage_search_box.html.erb
    app/views/general/_header.html.erb
    app/views/general/_locale_switcher.html.erb
    app/views/general/_responsive_credits.html.erb
    app/views/general/_responsive_footer.html.erb
    app/views/general/_responsive_header.html.erb
    app/views/general/_responsive_topnav.html.erb
    app/views/general/_topnav.html.erb
    app/views/general/blog.html.erb
    app/views/general/exception_caught.html.erb
    app/views/general/frontpage.html.erb
    app/views/general/search.html.erb
    app/views/help/_sidebar.html.erb
    app/views/help/about.html.erb
    app/views/help/alaveteli.html.erb
    app/views/help/api.html.erb
    app/views/help/contact.html.erb
    app/views/help/credits.html.erb
    app/views/help/officers.html.erb
    app/views/help/privacy.html.erb
    app/views/help/requesting.html.erb
    app/views/help/unhappy.html.erb
    app/views/info_request_batch/_batch_sent.html.erb
    app/views/layouts/default.html.erb
    app/views/outgoing_mailer/initial_request.text.erb
    app/views/public_body/_body_listing_single.html.erb
    app/views/public_body/list.html.erb
    app/views/public_body/show.html.erb
    app/views/public_body/statistics.html.erb
    app/views/public_body/view_email.html.erb
    app/views/public_body_change_requests/new.html.erb
    app/views/request/_act.html.erb
    app/views/request/_after_actions.html.erb
    app/views/request/_followup.html.erb
    app/views/request/_hidden_correspondence.html.erb
    app/views/request/_request_search_form.html.erb
    app/views/request/_request_sent.html.erb
    app/views/request/_restricted_correspondence.html.erb
    app/views/request/_search_ahead.html.erb
    app/views/request/_sidebar.html.erb
    app/views/request/followup_bad.html.erb
    app/views/request/followup_preview.html.erb
    app/views/request/list.html.erb
    app/views/request/new.html.erb
    app/views/request/new_bad_contact.html.erb
    app/views/request/preview.html.erb
    app/views/request/select_authorities.html.erb
    app/views/request/select_authority.html.erb
    app/views/request/show.html.erb
    app/views/request/show_response.html.erb
    app/views/request_game/play.html.erb
    app/views/request_mailer/comment_on_alert.text.erb
    app/views/request_mailer/comment_on_alert_plural.text.erb
    app/views/request_mailer/new_response.text.erb
    app/views/request_mailer/not_clarified_alert.text.erb
    app/views/request_mailer/old_unclassified_updated.text.erb
    app/views/request_mailer/overdue_alert.text.erb
    app/views/request_mailer/requires_admin.text.erb
    app/views/request_mailer/stopped_responses.text.erb
    app/views/request_mailer/very_overdue_alert.text.erb
    app/views/track/_tracking_links.html.erb
    app/views/user/_show_user_info.html.erb
    app/views/user/_signin.html.erb
    app/views/user/_signup.html.erb
    app/views/user/set_crop_profile_photo.html.erb
    app/views/user/set_draft_profile_photo.html.erb
    app/views/user/show.html.erb
    app/views/user/sign.html.erb
    app/views/user/signchangeemail.html.erb
    app/views/user/signchangepassword.html.erb
    app/views/user/signchangepassword_send_confirm.html.erb
    app/views/user/signin_successful.html.erb
    app/views/user/wall.html.erb
    app/views/user/wrong_user.html.erb
    app/views/user/wrong_user_unknown_email.html.erb
    app/views/widgets/new.html.erb

# Version 0.22.4.0

## Highlighted Features

* Set the return-path for the contact form mail (Louise Crow).

## Upgrade Notes

* There should be no action necessary.

# Version 0.22.3.0

## Highlighted Features

* Added additional transaction stats to /version.json endpoint (Gareth Rees).
* Added additional transaction stats to stats:show rake task (Gareth Rees).

## Upgrade Notes

* There should be no action necessary.

# Version 0.22.2.0

## Highlighted Features

* Adds filtering of incoming mail based on a spam score from SpamAssassin.
  Requests over a threshold can be discarded or sent to the holding pen.
  See http://alaveteli.org/docs/customising/config#incoming_email_spam_action
  for configuration instructions (Gareth Rees).

## Upgrade Notes

* There should be no action necessary.

# Version 0.22.1.0

## Highlighted Features

* The source code now uses two-space indentation (Gareth Rees).
* A `FACEBOOK_USERNAME` configuration option is now available (Gareth Rees).
* The [`json` API for public bodies](http://alaveteli.org/docs/developers/api/#json-structured-data)
  now includes statistics on the number of requests, number of visible successful classified requests,
  and number of successful, overdue, not held requests (Ross Jones).

## Upgrade Notes

* There should be no action necessary.
* Most templates have changed to two-space indentation. For ease of future
  upgrades you _should_ update your overrides to match.

# Version 0.22

## Highlighted Features

* Upgrades and fixes for security announcements CVE-2015-3225, CVE-2015-3227 and
  CVE-2015-1840 (Louise Crow).
* Attachment text conversion to UTF-8 is now handled in a clearer way by the
  `FoiAttachment` model. Censor rules are applied with the appropriate encoding
  (Louise Crow).
* A rake task `temp:fix_invalid_utf8` has been added to help people migrating an
  Alaveteli install from ruby 1.8.7 to a later ruby version (Louise Crow).
* An example wrapper script, `config/run-with-rbenv-path` has been added to run
  the mail scripts using the ruby version set by `rbenv`. Example code for this
  has also been added to the daemon and cron example files.
* Remove dependency on tools provided by sharutils package (Gareth Rees).
* Use rack-utf8_sanitizer to handle badly-formed UTF-8 in request URI and
  headers (Louise Crow).
* Correctly handle names with commas in ContactMailer (Louise Crow).
* Various performance improvements in InfoRequestEvent (Gareth Rees).
* Improve performance of PublicBodyController#show (Gareth Rees).
* Various performance improvements in PublicBody (Gareth Rees).
* General improvements to string encoding handling (Louise Crow).
* Allow locale specific language names (Louise Crow).
* Fix count of requests on authority page (Henare Degan).
* Added Croatian Alaveteli to the list of world FOI websites
  (Miroslav Schlossberg).
* Various code duplication cleanup (James McKinney).
* Improve error reporting on graph generation (Petter Reinholdtsen).
* Admin summary page performance improvements (Gareth Rees).
* Various performance improvements in InfoRequest (Gareth Rees).
* Add missing ttf-bitstream-vera package (Petter Reinholdtsen).
* Send mail import errors to exception notification address (Louise Crow).
* Add bullet for tracking N+1 queries in development environment. Turn on by
  setting `USE_BULLET_IN_DEVELOPMENT` to `true` (Gareth Rees).
* Performance improvement when initializing InfoRequest instances (Gareth Rees).
* root no longer required to read mail logs
* Code quality improvements to ActsAsXapian (Louise Crow).
* Don't put HTML entities in email subject lines (Henare Degan).
* Defunct authorities are removed from the list of authorities with missing
  emails on the admin summary page (Henare Degan).
* Correctly encode words to highlight (Caleb Tutty).
* The request email of a PublicBody with a blank request_email database
  attribute will not be overridden by `OVERRIDE_ALL_PUBLIC_BODY_REQUEST_EMAILS`
  (Henare Degan).
* Fixed a bug in the HealthChecksHelper when applying 'OK' style (Caleb Tutty).
* Keep cookies from txt files in suggested Varnish configuration (Henare Degan).
* Improvements to the Categorisation Game charts (Henare Degan).
* Destroying an InfoRequest now destroys associated Comments and CensorRules
  (Louise Crow).
* There is experimental support for using an STMP server, rather than sendmail,
  for outgoing mail. There is not yet any ability to retry if the SMTP server is
  unavailable (Caleb Tutty, Louise Crow).
* HTML 'widgets' advertising requests can be displayed on other sites in iframes.
  If `ENABLE_WIDGETS` is set to true in `general.yml` (the default is false), a link
  to the widget code will appear in the right hand sidebar of a request page.
  (Jody McIntyre, Louise Crow).
* Capistrano now caches themes (Henare Degan).
* Improve correspondence box padding (Luke Bacon).
* Improve empty PublicBody translation rejection (Henare Degan).
* New message attachment icons (Martin Wright).
* Improve localisation (Louise Crow, Petter Reinholdtsen, Gorm Eriksen).
* Update xapian-full-alaveteli for Ruby 2.1 compatibility (Louise Crow).
* Improve header search form (Luke Bacon).
* Fix 'link to this' button on touch devices (Luke Bacon).

## Upgrade Notes

* **Version 0.22 is the last release to support Ruby 1.8.7.**

  We have an evolving [upgrade guide](https://github.com/mysociety/alaveteli/wiki/Migrating-an-existing-Alaveteli-site-from-ruby-1.8.7)
  on the wiki, and we're always available on the
  [alaveteli-dev mailing list](https://groups.google.com/g/alaveteli-dev).
* Ruby version files are ignored – these are delegated to people's development
  or deployment environments.
  See https://groups.google.com/g/alaveteli-dev/c/Irs1zJ-8Wkw and e5180fa89.
* Ensure all overridden Ruby source files have encoding specifier. See
  576b58803.
* Memcached namespace is now dependent on Ruby version. No action required.
* Capistrano now caches themes in `shared/themes`. Run the `deploy:setup` task
  to create the shared directory before making a new code deploy.
* Example daemon files have been renamed (7af5e9d). You'll need to use the new
  names in any scripts or documentation you've written.
* Regenerate alert tracks and purge varnish daemons to get better stop daemon
  handling.
* Regenerate Varnish config so that cookies from txt files are not ignored.
  See db2db066.
* Regenerate the crontab so that root is no longer used to read mail logs.
* Give the unix application user membership of the adm group so that they can
  read the mail log files `usermod -a -G adm "$UNIX_USER"`
* Remove summary stats from admin summary page. They're duplicated on
  /admin/summary. No action required.
* The default branch has been changed from `rails-3-develop` to `develop`. Use
  of `rails-3-develop` will stop, and the branch will be removed at some point.
* Add the ttf-bitstream-vera package to provide Vera.ttf to the cron jobs.
* Alaveteli no longer requires the sharutils package.
* Remember to `rake db:migrate` and `git submodule update`
* If you handle attachment text in your theme, note that:
    * `FoiAttachment#body` will always return a binary encoded string
    * `FoiAttachment#body_as_text` will always return a UTF-8 encoded string
    * `FoiAttachment#default_body` will return a UTF-8 encoded string for text
      content types, and a binary encoded string for all other types.

### Changed Templates

The following templates have been changed. Please update overrides in your theme
to match the new templates.

    app/views/admin_general/index.html.erb
    app/views/admin_public_body/edit.html.erb
    app/views/comment/_comment_form.html.erb
    app/views/comment/_single_comment.html.erb
    app/views/general/_responsive_topnav.html.erb
    app/views/help/unhappy.html.erb
    app/views/public_body/show.html.erb
    app/views/public_body_change_requests/new.html.erb
    app/views/request/_act.html.erb
    app/views/request/_followup.html.erb
    app/views/request/_incoming_correspondence.html.erb
    app/views/request/_outgoing_correspondence.html.erb
    app/views/request/_request_listing_via_event.html.erb
    app/views/request/_request_search_form.html.erb
    app/views/request/_resent_outgoing_correspondence.html.erb
    app/views/request/new.html.erb
    app/views/request/new_bad_contact.html.erb
    app/views/request/show.html.erb
    app/views/request_game/play.html.erb
    app/views/track/_tracking_links.html.erb
    app/views/user/_user_listing_single.html.erb
    app/views/user/show.html.erb

# Version 0.21

## Highlighted Features
* Lots of improvements in the process of making a new
  request (Martin Wright, Gareth Rees, Louise Crow):
  * Removal of confusing AJAX results in `/select_authority`.
  * Better layout of search/filtering options on the authority pages.
  * Better layout of the authority pages on smaller screens.
  * The dynamic list of possibly related requests for a new request
    is now limited to requests to the same authority and capped at
    three requests
  * 'Create a new account' option now more prominent than 'Sign in' on `/sign_in`
  * Better options for sharing your request on social media, and other
    actions to take once the request is made.
* Some general security improvements:
  * State changing admin actions are now restricted to PUT or POST methods
    to protect against CSRF attacks, and now use more standard RESTful
    routing (Louise Crow).
  * Global request forgery protection is now used (Gareth Rees).
  * Some standard security headers are added by default (Louise Crow).
  * A TTL is enforced on session cookies (Louise Crow).
* Added a new `AUTHORITY_MUST_RESPOND` configuration variable. Set this to
  `true` If authorities must respond by law. Set to `false` otherwise. It
  defaults to `true`. At the moment this just tweaks some UI text (Gareth Rees).
* New rake task for cleaning theme translations - `rake
  gettext:clean_theme` (Gareth Rees).
* There's a new admin interface for adding public holidays for the site,
  to be used in calculating request due dates. Documentation for using
  this interface is available at
  http://alaveteli.org/docs/installing/next_steps/#add-some-public-holidays (Louise Crow).
* Some interface phrases have been grouped together for easier
  translation (Gareth Rees, Louise Crow).
* Now using the bootstrap js files from the bootstrap-sass gem.
* Confusing 'web analytics' section of admin pages removed (Henare Degan)
* Banned users can no longer update their profile (Gareth Rees).
* The code that removes email addresses and mobile phone numbers from
  the public view of requests an responses has been refactored, and the
  text that's used to replace the email addresses and phone numbers can
  now be translated (Louise Crow).
* Fixed a bug with the CSV import of authorities which have the same
  name in multiple locales (Louise Crow).
* No longer need to restart webserver when compacting Xapian database (Gareth
  Rees).
* `config/deploy.yml` now accepts a `daemon_name` parameter so that Capistrano
  can deploy multiple Alaveteli instances on the same host (Gareth Rees).

## Upgrade notes

* Admin route names have been standardised so if you have overridden
  templates that refer to admin routes, check the original templates to
  see if these need to be changed. URLs in rreviously sent admin emails about
  requested changes to authorities will need to be tweaked to work - from
  `admin/body/new?change_request_id=n` to `admin/bodies/new?change_request_id=n`
* CSRF protection is now used by default on forms using 'POST', and as a result, the navbar and front page
  search forms have been converted to use 'GET' rather than 'POST'. If you override `/app/views/general/_frontpage_search_box.html.erb`, `app/views/general/header.html.erb` or `app/views/general/_responsive_topnav.html.erb`, you should update the search forms in your templates to use 'GET'. Any forms of your own
  that use the 'POST' method should be generated in Rails or otherwise include a CSRF token. If
  they don't, logged-in users will be logged out when they use them.
* If you override the `app/views/user/_signin.html.erb` or
  `app/view/user/_signup.html.erb` templates, check the tabindex order
  is still sensible - the order of the elements on the page has changed
  - signup now appears on the left.
* If you override the application stylesheets rather than adding to them
  using a `custom.css` or `custom.scss` file, check that your
  stylesheets still order elements correctly in the templates
  `app/views/request/select_authority.html.erb`,
  `app/views/public_body/show.html.erb` and
  `app/views/request/new.html.erb`. Also, if you use the application
  stylesheets, but have overridden any of these templates or their partials, check to see
  if you need to update the order of elements in the templates.
* [Regenerate your crontab](http://alaveteli.org/docs/installing/manual_install/#generate-crontab)
  so that compacting the Xapian database only restarts the application, rather
  than the webserver. This requires the [appropriate SysVinit script](http://alaveteli.org/docs/installing/manual_install/#generate-application-daemon) to be installed.
* Alaveteli daemons must be executable by the app owner in a Capistrano setup.
  In a regular setup, the permissions should be `rwxr-xr-- root:alaveteli`.
* `config/sysvinit-thin.ugly` has been improved. Regenerate it with
  `rake config_files:convert_init_script`. See [the documentation](http://alaveteli.org/docs/installing/manual_install/#generate-application-daemon)
  for more information.
* This release includes an update to the commonlib submodule - you
  should be warned about this when running rails-post-deploy.

# Version 0.20

## Highlighted Features

* Upgrade compass-rails to version 2.0.0 (Louise Crow, Вальо)
* Added a fix to ensure attachments are rendered for emails sent with Apple Mail (Gareth Rees)
* Removed the authority preview from `/select_authority`. Clicking an authority now goes straight to the authority page (Gareth Rees)
* Allow closure of a change request without sending an email (Louise Crow)
* The sidebar in `app/views/public_body/show.html.erb` has been extracted to `app/views/public_body/_more_info.html.erb` to make overriding it in a theme easier (Gareth Rees)
* Allow resetting of the locale pattern on the locale routing filter (Louise Crow)
* Added filtering to the requests displayed on the user profile page (Gareth Rees)
* Add a Health Check page (Gareth Rees)
* Add a user interface for managing Public Body Categories (Liz Conlan, Louise Crow)
* Improve `CensorRule` validations. Please see Upgrade Notes if you have added or modified a `CensorRule` in your theme (Gareth Rees)
* Stop the `/blog` page throwing an exception if a correctly configured blog has no posts (Gareth Rees)
* Fixed a CSS issue with the authority preview container (Louise Crow)
* Sensible default values have been added to some configuration parameters. See upgrade notes for additional instruction (Gareth Rees)
* `general.yml-example` now contains full documentation and examples (Gareth Rees)
* CSV Import fields (for `/admin/body/import_csv`) are now configurable. This is useful if your theme adds additional attributes to `PublicBody` (Steven Day)

For example:

      # YOUR_THEME/lib/model_patches.rb
      # Extra fields can be appended to `csv_import_fields` in the format:
      # ['ATTRIBUTE_NAME', 'HELP_TEXT_DISPLAYED_IN_ADMIN_UI']
      #
      PublicBody.csv_import_fields << ['twitter_username', 'Do not include the @']

## Upgrade Notes

* Public body categories will now be stored in the database rather than being read directly from the `lib/public_body_categories_LOCALE` files. **Once you have upgraded, run `script/migrate-public-body-categories`to import the contents of the files into the database. All further changes will then need to be made via the administrative interface.** You can then remove any `pubic_body_categories_[locale].rb` files from your theme.  If your theme has any calls to `PublicBodyCategories` methods outside these files, you should update them to call the corresponding method on `PublicBodyCategory` instead.
* `OutgoingMessage#send_message` has been removed. We now perform email deliveries outside of the model layer in three steps:

Example:

    # Check the message is sendable
    if @outgoing_message.sendable?

        # Deliver the email
        mail_message = OutgoingMailer.initial_request(
            @outgoing_message.info_request,
            @outgoing_message
        ).deliver

        # Record the email delivery
        @outgoing_message.record_email_delivery(
            mail_message.to_addrs.join(', '),
            mail_message.message_id
        )
    end

See https://github.com/mysociety/alaveteli/pull/1889 for the full changes and feel free to ask on the [developer mailing list](https://groups.google.com/forum/#!forum/alaveteli-dev) if this change causes a problem.
* `MTA_LOG_PATH` now has a default value of `'/var/log/exim4/exim-mainlog-*'`. Check that your `MTA_LOG_PATH` setting is configured to the path where your mail logs are stored.
* `MAX_REQUESTS_PER_USER_PER_DAY` now has a default value of `6`. If you do not have a value set in `config/general.yml` you will need to set it to match your existing configuration. If you do not a `MAX_REQUESTS_PER_USER_PER_DAY` limit, set the value to an empty string (`''`).
* `INCOMING_EMAIL_PREFIX` now has a default of `'foi+'`. If you do not have a value set in `config/general.yml` you will need to set it to match your existing configuration. If you do not want an `INCOMING_EMAIL_PREFIX`,  set the value to an empty string (`''`, the previous default).

* An `admin` prefix has been added to the `:spam_addresses` resources. If you have used one of these paths in your theme, prefix the named route helper with `admin_`.
* `CensorRule` now validates the presence of all attributes at the model layer,
  rather than only as a database constraint. If you have added a `CensorRule` in
  your theme, you will now have to satisfy the additional validations on the
  `:replacement`, `:last_edit_comment` and `:last_edit_editor` attributes.
* `CensorRule#require_user_request_or_public_body`, `CensorRule#make_regexp` and
  `CensorRule#require_valid_regexp` have become private methods. If you override
  them in your theme, ensure they are preceded by the `private` keyword.

# Version 0.19

## Highlighted Features

* Improved documentation at http://alaveteli.org/docs (Louise Crow, Gareth Rees,
  Dave Whiteland)
* Added mySociety Launchpad PPA to supply updated version of pdftk (Louise Crow)
* Made default maintenance page generic (Gareth Rees)
* Support additional Vagrant operating system images (Gareth Rees)
* Add SysVinit for Phusion Passenger (Gareth Rees)
* Eager loading to speed up `body_request_events` API action (Louise Crow)
* Ability to update the status of external requests made via the API (Liz
  Conlan)
* Removed more mySociety internal dependencies from install script and example configuration and template files (Gareth Rees)
* Improved example configuration files (Gareth Rees)
* Support Portuguese locale (Louise Crow)
* Default to using UTF-8 encoded database for new installs and CI (Gareth Rees)
* Better config file generators in `lib/tasks/config_files.rake` (Gareth Rees)
* Improved search term highlighting (Gareth Rees)
* Added responsive styling (Louise Crow)
* Documentation tidying and redirection (Louise Crow)
* Allow a message with more than one event to be destroyed (Louise Crow)
* Makes public body stats available if configured (Gareth Rees)
* Cache-busting on request response notification emails (Gareth Rees)
* Better error handling on new requests (Louise Crow)
* Rake task for cleaning up holding pen events (`rake cleanup:holding_pen`)
  (Louise Crow)
* Added searching of bodies by short_name (Gareth Rees)
* Additional stats on `/version.json` (Gareth Rees)
* Minor tweaks to the homepage (Gareth Rees)
* Translation housekeeping (Louise Crow)
* Minor style updates to admin request edit page (Gareth Rees)

## Upgrade Notes

* `HighlightHelper#excerpt` backports the Rails 4 `excerpt` which requires a
  Hash for the options parameter rather than globbing the remaining arguments.

For example:

    - <%=h excerpt(info_request.initial_request_text, "", 100) %>
    + <%=h excerpt(info_request.initial_request_text, "", :radius => 100) %>

You will need to update any use of `excerpt` in your theme to use the Hash args.

* Ubuntu Precise users can get an updated version of pdftk from mySociety's PPA

Install the repo and update the sources:

    apt-get install python-software-properties
    add-apt-repository ppa:mysociety/alaveteli
    apt-get update

The mySociety pdftk package (`1.44-7~precise1ms1`) should now be the install
candidate:

    apt-cache policy pdftk

* Install `lockfile-progs` so that the `run-with-lockfile` shell script can be
  used instead of the C program
* Use responsive stylesheets in `config/general.yml`:
  `RESPONSIVE_STYLING: true`. If you don't currently use responsive styling,
  and you don't want to get switched over just set `RESPONSIVE_STYLING: false`
  and the fixed-width stylesheets will be used as before.
* Allow access to public body stats page if desired in `config/general/yml`:
  `PUBLIC_BODY_STATISTICS_PAGE: true`
* Run migrations to define track_things constraint correctly (Robin Houston) and
  add additional index for `event_type` on `info_request_events` (Steven Day)
* The `SHARED_DIRECTORIES` setting now includes `tmp/pids`. The notes below for
  updating the log directory should cover the update steps for `tmp/pids`.
* Capistrano now creates `SHARED_PATH/tmp/pids` and links `APP_ROOT/tmp/pids`
  here, as the alert tracks daemon writes its pids to the generally expected
  location of `APP_ROOT/tmp/pids`.
* rails-post-deploy no longer handles linking `APP_ROOT/log` to a log directory
  outside the app. Capistrano users will find that `:symlink_configuration` now
  links `APP_ROOT/log` to `SHARED_PATH/log`. Users who already use the
  `SHARED_FILES` and `SHARED_DIRECTORIES` settings in `config/general.yml`
  should add `log/` to the `SHARED_DIRECTORIES` setting. The existing mechanism
  for shared directories (in `script/rails-deploy-before-down`) will create the
  necessary link to `SHARED_FILES_PATH/log`. If your existing shared log
  directory is not at `SHARED_FILES_PATH/log`, move the directory and re-run
  `script/rails-post-deploy` to link up the new location. If you don't use
  `SHARED_FILES` and `SHARED_DIRECTORIES`, alaveteli will now write it's
  application logs to `APP_ROOT/log` rather than `APP_ROOT/../logs` by default.
* `public_body_change_requests/new.html.erb` has a new field for spam prevention
  so customisations of this template should be updated with:

    <p style="display:none;">
      <%= label_tag 'public_body_change_request[comment]', _('Do not fill in this field') %>
      <%= text_field_tag 'public_body_change_request[comment]' %>
    </p>
  This is the anti-spam honeypot.
*  The workaround for an old [bug](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=637239) in libc6 in squeeze has been removed. If you're running on squeeze, please make sure you're using the latest version of libc6 (2.11.3-4) to prevent the risk of segfaults.
* The capistrano `stop`, `start` and `restart` tasks now restart the app
  server via the service `/etc/init.d/alaveteli`. If you're using
  capistrano for deployment, make sure `/etc/init.d/alaveteli` exists
  and is current, and executable by the cap user. You can create it using the template
  `config/sysvinit-thin.ugly` or `config/sysvinit-passenger.ugly` as
  described in http://alaveteli.org/docs/installing/manual_install/#generate-alaveteli-service
* This release includes an update to the commonlib submodule - you
  should be warned about this when running rails-post-deploy.

# Version 0.18

## Highlighted features

* There is an alternative set of stylesheets and header and footer
  templates for rendering the site in a stripped-down, responsive way
  (so that it will display appropriately on mobile devices as well as
  larger screens). This can be customised in a theme. We'll be adding
  some corresponding stylesheets shortly to alavetelitheme to provide a
  nice basic look and feel that can be customised. Eventually these
  responsive stylesheets will become the default (Louise Crow).
* Improvements in the Vagrant file (update to v2 API, configuration of
  FQDN, VirtualBox memory, development environment, better
  documentation) (Gareth Rees)
* Full date/time of correspondence now displayed on hover (Gareth Rees)
* Admins can now hide annotations in bulk from the admin interface
  (Andrew Black)
* Admins can now mark non-request email addresses as spam-targets if
  they are only receiving spam, so that email sent to these addresses no
  longer shows up in the holding pen, but is silently discarded (Gareth
  Rees)
* The contact form now has an anti-spam honeypot, and prevents double
  submission (Gareth Rees)
* Improvements to some translatable strings so that they're not composed
  on the fly according to English grammar (Louise Crow)
* Fixed bugs in text conversion under Ruby 1.9 (Rowan Crawford),
  handling of messages directing people to other instances of Alaveteli
  (Louise Crow), link-to-this popup location, 404 handling, comments on
  requests that are closed to comments, missing title tags in HTML
  attachments, PDF conversion and public body batch updates (Gareth
  Rees).

## Upgrade notes

* To use the responsive stylesheets across the site, add
  `RESPONSIVE_STYLING: true` to general.yml. To preview the way a given
  page would appear with the new stylesheets, add the parameter
  `responsive=1` to the URL.
* Theme owners are required to update references to fancybox CSS and JS
  files.
Example:

    - <%= javascript_include_tag 'jquery.fancybox-1.3.4.pack.js' %>
    + <%= javascript_include_tag 'fancybox.js' %>

    - <%= stylesheet_link_tag 'jquery.fancybox-1.3.4.css', :rel => "stylesheet"
    + <%= stylesheet_link_tag 'fancybox.css', :rel => "stylesheet"  %>
* There are some new strings in this release for translation, so if your
  site isn't in English, make sure your translations are up to date
  before deploying to production
* If your theme overrides the help/contact template, you should
  add elements to the form to match those added to the main template:

    <p style="display:none;">
        <%= f.label :comment, 'Do not fill in this field' %>
        <%= f.text_field :comment %>
    </p>
  This is the anti-spam honeypot.

# Version 0.17

## Highlighted features

* There is some initial support for making a request to multiple
  authorities at once.
* There is a new form for users to request that a new authority should
  be added, or to request an update to the contact email used for an
  authority. Site admins are emailed about these requests, and can
  resolve them from the admin interface.
* For attachments where we rely on Google Document Viewer to display the
  HTML version, link to the HTTPS version where the Alaveteli site is
  served over HTTPS to avoid mixed content warnings and non display in
  some browsers (Matthew Somerville).
* The 'view requests' page now has some fragment caching backed by
  memcached to speed up serving commonly used lists of requests - e.g
  all successful requests. Like the caching introduced in release 0.16,
  this is controlled by the `CACHE_FRAGMENTS` parameter in the config
  file and will be on by default.
* A user's annotations can now be seen on their admin page (Andrew
  Black)
* Better detection of the quoted text of a previous email in the HTML
  parts of responses.
* Fixed bugs in the profile photos (György Peng), calendar translations
  (Mark Longair), the use of external utilities (Ian Chard), the
  internal admin authority locale handling (Mark Longair), badly formed
  attachment handling (Rowan Crawford).

## Upgrade notes

* To use the batch request functionality, set the `ALLOW_BATCH_REQUESTS`
  parameter to `true` in your config file. Once this is done, and the
  install has been restarted, any user for whom 'Can make batch
  requests' is checked in the admin interface should see a new link on
  the 'Select an authority' page that allows them to make a batch
  request.
* If your theme overrides the help/requesting template, you should
  update the link in the section on requesting new authorities so the
  link points to `<%= new_change_request_path %>` instead of `<%=
  help_contact_path %>`.
* If your site runs over HTTPS, some cached attachments may still
  contain links to Google Document Viewer with 'http', not 'https'. You
  can clear the cached attachments after upgrade, and they will be
  created with links that use the correct protocol.
* This release includes an update to the commonlib submodule - you
  should be warned about this when running rails-post-deploy.

# Version 0.16

## Highlighted features

* Upgrade of the Rails framework to 3.2.16
* Enabling the Rails asset pipeline for managing assets (more about the
  asset pipeline at http://guides.rubyonrails.org/asset_pipeline.html).
* The all authorities csv download now uses less system resources
* Ruby 2.0 is now included in the matrix of versions we run continuous
  integration tests against
* When using capistrano, the RAILS_ENV can now be explicitly set from
  deploy.yml
* The front page and request pages once more use fragment caching backed
  by memcached to speed up serving of slow parts of these pages
* The robots.txt file has been updated to allow crawling of response
  attachment files (in original and HTML versions)
* The `themes:install` rake task is kinder to developers; it no longer
  removes and reclones themes, destroying local changes, and it keeps
  themes as git repositories.
* Social media elements (the blog, twitter feed) are only included if
  the appropriate config variables (BLOG_FEED and TWITTER_USERNAME) have
  been populated.
* Some fixes to the treatment of hyphenated/underscored locales so that
  public body translations are consistently stored using the underscore
  format of the locale (so 'he_IL', not 'he-IL').
* The popup message elements for temporary notices and for letting users
  know about other sites have been made consistent and now use simpler
  styles.

## Upgrade notes

* You will need to update your theme to use the asset pipeline - notes
  on how to do this are in doc/THEME-ASSETS-UPGRADE.md
* The syntax of the highlight and excerpt methods has changed, so if you
  use these in your theme, you may see deprecation warnings until you
  update them. More information at http://apidock.com/rails/v3.2.13/ActionView/Helpers/TextHelper/highlight
  and
  http://apidock.com/rails/v3.2.13/ActionView/Helpers/TextHelper/excerpt
* If you don't want to use fragment caching, you can turn it off in your
  config file by setting `CACHE_FRAGMENTS` to `false`.
* If you use a locale with an underscore in it, you should double check
  that the locale field of your `public_body_translations` table shows
  the underscore version of the locale name.
* This release includes an update to the commonlib submodule - you
  should be warned about this when running rails-post-deploy
* All code has been moved out of the deprecated plugin path
  `vendor/plugins`. Once you are up and running under 0.16, you should
  check that your xapian databases have all been copied to
  `lib/acts_as_xapian/xapiandbs` (the code in
  `config/initializers/acts_as_xapian` should do this), and then check
  and remove any files under vendor/plugins so that you won't get
  deprecation warnings about having Rails 2.3 style plugins (deprecation
  warnings can result in incoming mail getting an auto reply under some
  email configs).
* If you have any custom styles that rely on the absolute positioning
  of the 'banner' and 'wrapper' elements, they may need to be updated.
* Cached HTML versions of attachments in cache/attachments_production/
  will have obsolete links to `/stylesheets/main.css` and
  `/images/navimg/logo-trans-small.png`. You can resolve these by either
  moving the cached attachments away and allowing them to be regenerated
  on demand, or by symlinking `public/stylesheets/main.css` to
  `public/assets/application.css` and
  `public/images/navimg/logo-trans-small.png` to
  `public/assets/navimg/logo-trans-small.png`.

#  Version 0.15

## Highlighted features

* A new install script for setting up Alaveteli automatically on
  a fresh Debian wheezy or Ubuntu precise server, and a
  Vagrantfile so that it can be easily invoked by `vagrant up`
* Salutations in outgoing messages now can contain regular
  expression special characters.
* The links to public bodies from the first letters of the
  alphabet now work properly in when the letter would be
  represented by multiple bytes in UTF-8.
* There are improvements to searching for public bodies and
  when the "ask us to add one" message is shown.
* There is a fix for the
  [long-standing error](https://github.com/mysociety/alaveteli/issues/555)
  about duplicate Xapian job creation.
* A new rake task for importing large numbers of public bodies
  from CSV files: `rake import:import_csv`.
* Various improvements to the public body statistics graphs,
  thanks to feedback from the WDTK volunteers.
* The new_relic gem has been updated (Matthew Landauer)
* An example nginx config file for running Alaveteli behind
  nginx: `config/nginx.conf.example`.
* There's now a simple script for switching between themes
  (`script/switch-theme.rb`) for developers who have to work on
  more than one jurisdiction's theme.

# Version 0.14

## Highlighted features
* There is now an option to display a public body statistics page (currently not linked to from anywhere) showing bodies with the most requests, most successful requests, fewest successful requests, most overdue requests, and bodies that reply most frequently with "Not Held" - see Upgrade notes for how to turn this option on. (Mark Longair)
* Individual incoming and outgoing messages can be made hidden, or requester_only from the admin interface.
* Zip downloads now can be run in single-threaded instances, and use send_file rather than a redirect to serve up cached zip files.
* Starting to use factory_girl to generate model instances for use in specs - hopefully in the long term removing dependencies between specs, and allowing them to run faster once we can remove the loading of fixtures each time.
* Fix to allow public body list page to use current, not default locale, with optional fallback to default [issue #1000](https://github.com/mysociety/alaveteli/issues/1000) - see Upgrade notes for fallback option (Mark Longair)
* Fix to allow request titles composed of only unicode characters [issue #902](https://github.com/mysociety/alaveteli/issues/902)
* Fix for occasional errors caused by race conditions in xapian updates [issue #555](https://github.com/mysociety/alaveteli/issues/555)
* Diagnostic errors are now not shown for local requests, so that the user-facing error pages will be shown when running Alaveteli behind a proxy in production (Henare Degan)

## Upgrade notes
* By default, Alaveteli will now serve up request zip files itself, which will occupy a Rails process until the file has been received. To pass these files off to Apache, and free up the Rails process, install the libapache2-mod-xsendfile package, and update your httpd.conf file with the new Sendfile clause at the end of config/httpd.conf-example).
* In your production install, from the Alaveteli directory (as the Alaveteli deploy user), run the following commands to remove the zip download directory from direct access by your webserver, and preserve any cached zip files:
`mkdir cache/zips/production/`
`mv cache/zips/download cache/zips/production/download`
`rm public/download`
* This release upgrades the assumed version of Ubuntu from lucid (10.04) to precise (12.04)
* This release upgrades rubygems in config/packages - version 1.8.15 is available from squeeze-backports on Debian or by default in Ubuntu precise. This upgrade may result in "invalid date format in specification:" errors - these should be fixable by manually deleting the gems specs that are being referenced in the error and re-running rails-post-deploy
* If you would like to have a public body statistics page (this will be publicly available), set the `PUBLIC_BODY_STATISTICS_PAGE` param in general.yml to `true`. You should also add a new cron job based on the one in config/crontab-example `https://github.com/mysociety/alaveteli/blob/develop/config/crontab-example#L29` to update the public body stats each day.
* If you would like the public body list page to include bodies that have no translation in the current locale, but do have a translation in the default locale, add a `PUBLIC_BODY_LIST_FALLBACK_TO_DEFAULT_LOCALE` param set to `true` to your config/general.yml file.


# Version 0.13
## Highlighted features

* Fix for bug that resulted in some incorrect results when using search by request status [issue #460](https://github.com/mysociety/alaveteli/issues/460). You can view and fix requests with inconsistent state history using `rake temp:fix_bad_request_states`
* All status updates (whether by the request owner or another user) are now logged in the event history, for better audit) (Matthew Landauer)
* Fix for bug that dropped accented characters from URLs [issue #282](https://github.com/mysociety/alaveteli/issues/282) (zejn)
* A fix for a bug that produced binary mask errors when handling multibyte characters in responses [issue #991](https://github.com/mysociety/alaveteli/issues/991)
* Some locale fixes for locales with a dash in them [issue #998](https://github.com/mysociety/alaveteli/issues/998) and [issue #999](https://github.com/mysociety/alaveteli/issues/999).
* Some improvements in the labelling of defunct authorities (Matthew Somerville)
* The addition of a check on the status of the commonlib submodule to the rails-post-deploy script.

## Upgrade notes
* Check out this version and run `rails-post-deploy` as usual.
* This release includes an update to the commonlib submodule - you should now be warned about this on running `rails-post-deploy`. You can update to the new version with `git submodule update`.
* After deploying, run `rake temp:fix_bad_request_states` to find and list requests that have an inconsistent history - run `rake temp:fix_bad_request_states DRYRUN=0` to fix them.

# Version 0.12
## Highlighted features
*  Remove support for theme stylesheet inclusion via template (deprecated in version 0.5)
* Addition of a simple JSON API for querying the Ruby and Alaveteli version of an Alaveteli instance - made available at /version.json (Matthew Landauer)
* Users can now give more information when reporting a request as unsuitable (Matthew Landauer)
* The donation url presented to users when they report their request as successful or partially successful is now option and the url itself can be configured using the config param DONATION_URL
* Internal review request text is now translatable
* config/crontab.ugly is now config/crontab-example
* Search query highlighting should now work with non-ascii characters [issue #505](https://github.com/mysociety/alaveteli/issues/505) (Matthew Landauer)
* A bug that allowed people to sign up with email addresses with spaces in them has been fixed [issue #980](https://github.com/mysociety/alaveteli/issues/980). Any existing email addresses with spaces in them will cause problems e.g. when the cron scripts encounter them. You can fix them manually, or by running `rake temp:clean_up_emails_with_spaces` from `lib/tasks/temp.rake`
* [List of issues on github](https://github.com/mysociety/alaveteli/issues?milestone=30&state=closed)

## Upgrade notes
* Check out this version and run `rails-post-deploy` as usual.
* Add a DONATION_URL to your config/general.yml file if you want to use your own donation URL.

# Version 0.11
## Highlighted features
* Upgrade of the Rails framework to version 3.1.12 (Henare Degan, Matthew Landauer, Mark Longair, Louise Crow)

## Upgrade notes
* Manually remove vendor/rails-locales
* Themes created for 0.9 and below should be updated to work with Rails 3. See `THEMES-UPGRADE.md` for notes on upgrading your theme. You will need to manually remove your old theme directory before running `rails-post-deploy`.
* The `config/httpd.conf` has moved to `config/httpd.conf-example`, as it may need customization before deploying. It also has a new line setting RackEnv to production - copy this to your config/httpd.conf file.
* Alaveteli now uses the [mail gem](https://github.com/mikel/mail) rather than [tmail](https://github.com/mikel/tmail) to handle mail. If you're using Exim as your MTA, you'll need to use the setting `extract_addresses_remove_arguments = false` in your Exim conf (see INSTALL-exim4.md for details). This means it won't remove addresses specified with -t on command line from the mail recipient list.

# Version 0.9
## Highlighted features
* Consistent and more informative variable interpolation syntax in translated phrases. All of these phrases will now appear in the form "There are {{count}} people following this request", where some were previously in the form "There are %s people following this request". (Matthew Landauer)
* Replaces deprecated calls to with_locale on ActiveRecord classes in preparation for upgrade to Globalize3 (Matthew Landauer)
* Fixes a database deadlock bug caused by near-simultaneous incoming emails for the same info request (Mark Longair)

## Upgrade notes
* Check out this version and run `rails-post-deploy` as usual.


# Version 0.8
## Highlighted features
* Support for running the site over SSL/TLS only and corresponding removal of support for a proxied admin interface, including the deprecation of the main_url and admin_url helpers.
* Merging of the adminbootstrap theme into core Alaveteli, replacing the existing admin theme. (Matthew Landauer)
* Move to HTML 5 (Matthew Landauer)
* More consistent UI for links in the admin interface
* [Security] Upgrades the Rails version to 2.3.17 to get fixes for CVE-2013-0277, CVE-2013-0276 (Although core Alaveteli does not use serialize or attr_protected), upgrade JSON gem to get fix for CVE-2013-0269.
* A bugfix for Chrome's autofilling of signup fields (Vaughan Rouesnel)
* Improvements to the accessibility of the search boxes (Nathan Jenkins)
* Only one email sent when asking for admin attention to a request  [issue #789](https://github.com/mysociety/alaveteli/pull/864) (Matthew Landauer)
* A number of XSS escaping fixes for Version 0.7 (Matthew Landauer)
* The emergency admin account can now be disabled

## Upgrade notes
* Check out this version and run `rails-post-deploy` as usual.
* Remove adminbootstrap from the THEME_URLS or THEME_URL config variable, and remove vendor/plugins/adminbootstraptheme, and the softlink public/adminbootstraptheme.
* There is a new config variable FORCE_SSL, which defaults to true, meaning that Alaveteli will redirect all "http" requests to "https", set the Strict-Transport-Security header and flag all cookies as "secure". For more information about running your install over SSL/TLS, see the [install guide](https://github.com/mysociety/alaveteli/blob/develop/doc/INSTALL.md#set-up-production-web-server). If you don't want to run over SSL/TLS, add the config variable FORCE_SSL to your config/general.yml and set it to false.
* If you would like to disable the emergency user account, set DISABLE_EMERGENCY_USER to true in you config/general.yml

# Version 0.7
## Highlighted features
* [Security] Upgrades the Rails version from 2.3.15 to 2.3.16 to get fix for a critical security flaw in Rails (CVE-2013-0333).
* Adds rails_xss gem to make HTML escaping the default behaviour in views.
* Allows cap rake:themes:install to be run standalone and in the context of a deploy.
* Gem bundle is always installed in the vendor directory, even in development mode.
* Interlock plugin removed.
* Models have named validation methods, and don't overwrite validate anymore.

## Upgrade notes
* Check out this version and run `rails-post-deploy` as usual.
* Check your themes for any strings that are now being escaped but shouldn't be and either use raw or .html_safe to resolve them. Don't do this with strings from user input!

# Version 0.6.9
## Highlighted features
* [Security] Fix for security issue where image files from HTML conversion on hidden/requester-only requests were accessible without authentication [issue #739](https://github.com/mysociety/alaveteli/issues/739).
* [Security] Fix for issue where the zip file download function was available for logged-in users even on hidden/requester-only requests [issue #743](https://github.com/mysociety/alaveteli/issues/743)
* [Security] Upgrades to Rails 2.3.15 to get fixes for Rails security flaws CVE-2012-5664 and CVE-2013-0156. In addition, switches to use Rails pulled from a clone in the mySociety github account, which has had the CVE-2013-0155 2.3 series patch applied to it.
* Isolation of mail handling code in the MailHandler module in lib/mail_handler
* Tests run under Ruby 1.9.3 - *running the app under 1.9 not yet advised*.
* Routes without a locale part can be enabled for the default locale - see upgrade notes
* Fixes to support themed error pages, and allow responsive themes (Matthew Landauer, Brendan Molloy)
* Migrations run under sqlite (Stefan Langenmaier)
* Time zone fixes (Henare Degan)
* Faster tests (Henare Degan)

* [List of issues on github](https://github.com/mysociety/alaveteli/issues?milestone=25&state=closed)

## Upgrade notes
* Note the new config variable INCLUDE_DEFAULT_LOCALE_IN_URLS (if not set defaults to true, which should replicate existing behaviour)
* Check out this version and run `rails-post-deploy` as usual.

# Version 0.6.8
## Highlighted features

* Support for using Postfix as Alaveteli's MTA, instead of Exim (Matthew Landauer)
* Some preparation for getting Alaveteli working with Ruby 1.9 (James McKinney) - more to come here in future releases!
* Optional support for using New Relic for performance monitoring (Matthew Landauer)
* Support for showing all dates and times in the local time zone (Matthew Landauer)
* Display of authority disclosure logs where the URL is added (Matthew Landauer)
* Better handling of nil/empty option config parameters (Henare Degan)
* The option to specify a particular theme branch to use (Matthew Landauer)
* Some performance improvements, particularly over 0.6.7 (Louise Crow)

* [List of issues on github](https://github.com/mysociety/alaveteli/issues?milestone=24&state=closed)

## Upgrade notes
* Ensure you have values for new config variables (see `config/general.yml-example`):
  * TIME_ZONE (if not set, defaults to UTC)
  * TWITTER_WIDGET_ID (no Twitter widget is displayed if not set)
  * THEME_BRANCH (defaults to tagged version specific to your version of alaveteli or, failing that, to master)
  * MTA_LOG_PATH
  * MTA_LOG_TYPE (defaults to Exim)
* IMPORTANT - Copy config/newrelic.yml-example to config/newrelic.yml - by default monitoring is switched off, see https://github.com/newrelic/rpm for instructions on switching on local and remote performance analysis.
* Check out this version and run `rails-post-deploy` as usual.
* Note that mailcatcher is now used in development - see http://mailcatcher.me/ for details

# Version 0.6.7
## Highlighted features
* The ability to calculate due dates using calendar, not working days (Matthew Landauer)
* A refactor and standardization of the configuration variables and defaults using a central module (Matthew Landauer)
* The use of full URLs in admin attention emails, and associated modification of the admin_url helper to always return full urls (Henare Degan)
* The ability to disable comments on a request (Robin Houston)
* Some previously missed strings for translation, courtesy of the Czech translation team

* [List of issues on github](https://github.com/mysociety/alaveteli/issues?milestone=23&state=closed)


## Upgrade notes

* Themes created for 0.6.6 and below should be updated to use the new Configuration module wherever they used Config.get directly previously.
* Check out this version and run `rails-post-deploy` as usual.


# Version 0.6.6
## Highlighted features
* Adds deployment via Capistrano - see DEPLOY.md for details
* Speeds up several admin pages that were slow in large installs

* [List of issues on github](https://github.com/mysociety/alaveteli/issues?milestone=22&state=closed)

## Upgrade notes

* Check out this version and run `rails-post-deploy` as usual.
* Run `rake temp:populate_request_classifications` to populate the new request_classifications table which is used in generating the request categorisation game league tables and progress widget.

# Version 0.6.5
* This is a minor release, to update all documentation and example files to reflect the move of the official repository to http://github.com/mysociety/alaveteli and the alavetelitheme and adminbootstraptheme themes to http://github.com/mysociety/alavetelitheme and http://github.com/mysociety/adminbootstraptheme respectively.
* Some basic versioning has been added for themes. An ALAVETELI_VERSION constant has been added in config/environment.rb. When loading themes, `rails-post-deploy` now looks for a tag on the theme repository in the form 'use-with-alaveteli-0.6.5' that matches the ALAVETELI_VERSION being deployed - if it finds such a tag, the theme will be checked out from that tag, rather than from the HEAD of the theme repository. If no such tag is found, HEAD is used, as before [issue #573](https://github.com/mysociety/alaveteli/issues/573).
* Apache has been configured to serve cached HTML versions of attached files (and associated images) directly from the file cache, as well as the original versions [issue #580](https://github.com/mysociety/alaveteli/issues/580).
* PublicBodyCategories have a couple of new methods for more easily working with headings [issue #575](https://github.com/mysociety/alaveteli/issues/575).

* [List of issues on github](https://github.com/mysociety/alaveteli/issues?milestone=21&state=closed)

## Upgrade notes

* Please update your `THEME_URLS` to point to http://github.com/mysociety/alavetelitheme and http://github.com/mysociety/adminbootstraptheme if you are using the alavetelitheme or adminbootstraptheme themes.

* Check out this version and run `rails-post-deploy` as usual.

# Version 0.6.4
## Highlighted features
* This is a minor bugfix release, mainly to fix bugs related to external request handling.
* [List of issues on github](https://github.com/mysociety/alaveteli/issues?milestone=18&state=closed)
* [List of commits since last release](https://github.com/mysociety/alaveteli/compare/master...release/0.6.4)

## Upgrade notes

* No special action required -- just check out this version and run
  `rails-post-deploy` as usual.

# Version 0.6.3
## Highlighted features
* This is a minor release, mainly to publish new customisation
  features required by the upcoming
  [Czech Republic theme](https://github.com/pepe/ipvtheme)
* Administrators can now use regular expressions when making Censor Rules
* It is also now possible to create "global" Censor Rules that apply
  to all content types in the site; however, this power is not exposed
  to UI users.
* Some new i18n fixes and template refactoring to allow more extensive
  customisation in themes
* Themes can now provide a `post_install.rb` script that is executed
  by `rails-post-deploy`
* [List of issues on github](https://github.com/mysociety/alaveteli/issues?milestone=17&state=closed)

## Upgrade notes

* No special action required -- just check out this version and run
  `rails-post-deploy` as usual.

# Version 0.6.2
## Highlighted features

* This is a minor release to fix small bugs in documentation and install/upgrade process
* It also includes support for [Continuous Integration using Travis](http://travis-ci.org/)

## Upgrade notes

* No special action required -- just check out this version and run
  `rails-post-deploy` as usual.

# Version 0.6.1
## Highlighted features

* Fixes important security bug [issue #515](https://github.com/mysociety/alaveteli/issues/515)
* Show admin nav bar when browsing main site
* A new API for adding requests and correspondence to an Alaveteli
  instance, designed for use by public bodies that wish to use
  Alaveteli as a disclosure log.  See
  [the wiki](https://github.com/mysociety/alaveteli/wiki/API) for some
  documentation.
* [Full list of changes on github](https://github.com/mysociety/alaveteli/issues?milestone=8&state=closed)

## Upgrade notes

* No special action required -- just check out this version and run
  `rails-post-deploy` as usual.

# Version 0.6

## Highlighted features

* Ruby dependencies are now handled by Bundler
* Support for invalidating accelerator cache -- this makes it much
  less likely, when using Varnish, that users will be presented with
  stale content.  Fixes

* Adding a `GA_CODE` to `general.yml` will cause the relevant Google
  Analytics code to be added to your rendered pages
* It is now possible to have more than one theme installed.  The
  behaviour of multiple themes is now layered in the reverse order
  they're listed in the config file.  See the variable `THEME_URLS` in
  `general.yml-example` for an example.
* A new, experimental theme for the administrative interface.  It's
  currently packaged as a standalone theme, but will be merged into
  the core once it's been tested and iterated in production a few
  times.  Thanks to @wombleton for kicking this off!
* Alert subscriptions are now referred to as "following" a request (or
  group of requests) throughout the UI.  When a user "follows" a
  request, updates regarding that request are posted on a new "wall"
  page.  Now they have a wall, users can opt not to receive alerts by
  email.
* New features to support fast post-moderation of bad requests: a
  button for users to report potentially unsuitable requests, and a
  form control in the administrative interface that hides a request
  and sends the user an email explaining why.
* A bug which prevented locales containing underscores (e.g. `en_GB`)
  was fixed
  ([issue #503](https://github.com/mysociety/alaveteli/issues/503))
* Error pages are now presented with styling from themes
* [Full list of changes on github](https://github.com/mysociety/alaveteli/issues?milestone=13&state=closed)

## Upgrade notes

* As a result of using bundler, the list of software packages that
  should be installed has changed.  On Debian, you can run:

      sudo apt-get install `cut -d " " -f 1 config/packages | grep -v "^#"`

  [This gist](https://gist.github.com/2584766) shows the changes to
  `config/packages` since the previous release.

* Existing installations will need to install Bundler.  On Debian this
  is done by the above command.  See `INSTALL.md` for details.

* Because dependencies are now handled by Bundler, when you next run
  the `rails-post-deploy` script, it will download, compile and
  install various things.  Part of this is compiling xapian, which will
  take a *long* time (subsequent deployments will be much faster)

* To support invalidating the Varnish cache, ensure that there's a
  value for `VARNISH_HOST` in `general.yml` (normally this would be
  `localhost`).  You will also need to update your Varnish server to
  support PURGE requests.  The example configuration provided at
  `config/varnish-alaveteli.vcl` will work for Varnish 3 and above. If
  you leave `VARNISH_HOST` blank, it will have no effect.  Finally,
  you should install the `purge-varnish` init script that's provided
  in `ugly` format at `config/purge-varnish-debian.ugly` to ensure the
  purge queue is emptied regularly.  Once deployed, you should also
  check your production log for lines starting `PURGE:` to ensure the
  purges are successful (a failure will typically be due to a
  misconfigured Varnish).  If purges are unsuccessful, the conseqence
  is that individual request pages that are served to anonymous users
  will be up to 24 hours out of date.

* Administrators are now assumed to log in using standard user accounts
  with superuser privileges (see 'Administrator Privileges' in
  `INSTALL.md`). The old-style admin account (using credentials from
  `general.yml`) is now known as the "emergency user".  Deployments
  that previously bypassed admin authentication should set the new
  `SKIP_ADMIN_AUTH` config variable to `true`.

* If you want to try out the new administrator theme, copy the sample
  `THEME_URLS` config from `general.yml-example` and run
  `./script/rails-post-deploy`.  If you don't like it, turn it off
  again by removing the line referring to the theme
  (`adminbootstraptheme`) -- but email the mailing list first,
  explaining why!  The intention is to merge this theme into the
  Alaveteli core in a future release.

* If you are already using Google Analytics, you are probably
  including the tracking code manually in your theme.  If you'd like
  to use Alaveteli's support for Google Analytics, set the `GA_CODE`
  in `general.yml` and remove all reference to the tracking code from
  your theme.

* Here's a list of all the new config variables you might want to change:
  * `THEME_URLS`
  * `SKIP_ADMIN_AUTH`
  * `VARNISH_HOST`
  * `GA_CODE`

# Version 0.5.2

This is a hotfix to fix occasional problems importing public body CSVs

# Version 0.5.1

## Highlighted features

This release was mainly to address issue #418, a regression introduced
in 0.5, which was causing deployment problems:

* Setting `STAGING_SITE: 0` in `general.yml` and running
  `script/rails-post-deploy` will ensure the correct behaviour in
  production environments
* It should now be safe to run `rake spec` on a production server

There is one minor new feature in this release:

* Administrators can follow the auto-login URLs forwarded in emails
  from users who want support, and they will remain logged in as
  themselves.

We now have a most of a Czech translation (thanks Josef Pospisil!)

Finally, this release also addresses a number of small bugs, including
the (potentially) important issue #408.

As usual, there is a [full list of changes on github](https://github.com/mysociety/alaveteli/issues?milestone=9&state=closed)

## Upgrade notes

* On a production server, ensure that `STAGING_SITE` is set to `0`,
  and then run `script/rails-post-deploy` as usual.

# Version 0.5

## Highlighted features
* It should now be possible to develop the software on OSX
* Base design refactored: CSS simplified and reduced, base design colours removed, now provided in example Alaveteli theme override
* It is now possible to rebuild the xapian index for specific terms, rather than having to drop and rebuild the entire database every time (as previously).  See rake xapian:rebuild_index for more info.
* When listing authorities, show all authorities in default locale, rather than only those in the currently selected locale.
* Ensure incoming emails are only ever parsed once (should give a performance boost)
* Added a simple rate-limiting feature: restrict the number of requests users can make per day, except if explicitly unrestricted in the admin interface
* [Full list of changes on github](https://github.com/mysociety/alaveteli/issues?state=closed&milestone=9)

## Upgrade notes
* **IMPORTANT! We now depend on Xapian 1.2**, which means you may need to install Xapian from backports.  See [issue #159](https://github.com/mysociety/alaveteli/issues/159) for more info.
* Themes created for 0.4 and below should be changed to match the new format (although the old way should continue to work):
  * You should create a resources folder at `<yourtheme>/public/` and symlink to it from the main rails app.  See the `install.rb` in `alaveteli-theme` example theme for details.
  * Your styles should be moved from `general/custom_css.rhtml` to a standalone stylesheet in `<yourtheme>/public/stylesheets/`
  * The partial at `general/_before_head_end.rhtml` should be changed in the theme to include this stylesheet
* [issue #281](https://github.com/mysociety/alaveteli/issues/281) fixes some bugs relating to display of internationalised emails.  To fix any wrongly displayed emails, you'll need to run the script at `script/clear-caches` so that the caches can be regenerated
* During this release, a bug was discovered in pdftk 1.44 which caused it to loop forever.  Until it's incorporated into an official release, you'll need to patch it yourself or use the Debian package compiled by mySociety (see link in [issue 305](https://github.com/mysociety/alaveteli/issues/305))
* Ensure you have values for new config variables (see `config/general.yml-example`):
  * EXCEPTION_NOTIFICATIONS_FROM
  * EXCEPTION_NOTIFICATIONS_TO
* The new optional config variable MAX_REQUESTS_PER_USER_PER_DAY can be set to limit the number of requests each user can make per day.
* The recommended Varnish config has changed, so that we ignore more cookies.  You should review your Varnish config with respect to the example at `config/varnish-alaveteli.vcl`.
* Consider setting elinks global config as described in the "Troubleshooting" section of INSTALL.md

# Version 0.4

## Highlighted features
* Complete overhaul of design, including improved search, modern look and feel, more twitter links, etc
* A banner alerts visitors from other countries to existing sites in their country, or exhorts them to make their own
* Bounce emails that result from user alerts are automatically processed and hard bouncing accounts do not continue to receive alerts.
  See the new instructions in INSTALL-exim4.md for details of how to set this up.
* Logged in users now have the ability to download a zipfile of the entire correspondence for a request
* Improved UI for responding to requests.  The user now has a single option to "reply" at the bottom of a request, and can adjust who they are replying to on the next page
* [Full list of changes on github](https://github.com/mysociety/alaveteli/issues?sort=created&direction=desc&state=closed&milestone=7)

## Upgrade notes
* Remember to `rake db:migrate` and `git submodule update`
* Ensure you have values for new config variables (see `config/general.yml-example`):
  * FORWARD_NONBOUNCE_RESPONSES_TO
  * TRACK_SENDER_EMAIL
  * TRACK_SENDER_NAME
  * HTML_TO_PDF_COMMAND
  * NEW_RESPONSE_REMINDER_AFTER_DAYS
  * FORCE_REGISTRATION_ON_NEW_REQUEST
* The config variable `FRONTPAGE_SEARCH_EXAMPLES` is no longer used, so you should remove it to avoid confusion.
* Execute `script/rebuild-xapian-index` to create new xapian index
  terms used in latest version of search (can take a long time)
* Install wkhtmltopdf to enable PDFs in downloadable zipfiles.  A
  static binary is recommended on Linux in order to run the command
  headless: http://code.google.com/p/wkhtmltopdf/downloads/list
* Ensure your webserver can serve up generated files by symlinking `cache/zips/download` to `public/download` (this is also done by the `rails-post-deploy` script).  If you're using Passenger + Apache, you'll need to add a `PassengerResolveSymlinksInDocumentRoot on` directive to the configuration.
  * Note that the zipfile download functionality will currently hang if you're running Alaveteli single-threaded, as it creates a new request to the server to get the print stylesheet version!
* Configure your MTA to handle bounce emails from alerts (see INSTALL-exim4.md)

# Version 0.3

## Highlighted features
* New search filters / UI on request page, authorities page, and search page.  Upgrades require a rebuild of the Xapian index (`./script/xapian-index-rebuild`).  Design isn't beautiful; to be fixed in next release.
* Introduce reCaptcha for people apparently coming from foreign countries (to combat spam) (requires values for new config variables `ISO_COUNTRY_CODE` and `GAZE_URL`, and existing config variables `RECAPTCHA_PUBLIC_KEY` and `RECAPTCHA_PRIVATE_KEY`)
* Better admin interface for editing multiple translations of a public body at once
## Other
* [Full list of changes on github](https://github.com/mysociety/alaveteli/issues?milestone=5&state=closed)
