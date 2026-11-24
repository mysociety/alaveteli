---
layout: page
title: Deploying
---

# Deploying Alaveteli

<p class="lead">
  When you change your site, for example to install a new release, you must
  <strong>deploy</strong> the change to your server. This page tells you what
  a deployment must do, especially on your
  <a href="{{ page.baseurl }}/docs/glossary/#production" class="glossary__link">production server</a>.
</p>

<div class="attention-box warning">
  Alaveteli 0.47.0.0 removed the Capistrano deployment mechanism, because it
  no longer worked. If you used it, remove your <code>Capfile</code> and
  <code>config/deploy.rb</code>, and deploy by another method.
</div>

## Why deploy?

Although you can [install Alaveteli]({{ page.baseurl }}/docs/installing/) in a number
of ways, once you're running, sooner or later you'll need to make changes to
the site. A common example is updating your site when we issue a new release.

Do not edit files on your
<a href="{{ page.baseurl }}/docs/glossary/#production" class="glossary__link">production server</a>
or your
<a href="{{ page.baseurl }}/docs/glossary/#staging" class="glossary__link">staging server</a>
by hand. Use the same steps each time you deploy. Write them down, or put them
in a script or a deployment tool, so that nobody forgets a step.

## What a deployment must do

Run these steps as the Unix user that runs Alaveteli, from the Alaveteli
directory (likely to be `/var/www/YOUR-SITE/alaveteli/`):

1. Get the code for the release that you want. Use the release tag, for
   example `git fetch --tags && git checkout 0.47.0.0`. Then run
   `git submodule update`.
2. Run `script/rails-post-deploy`. This script installs the Ruby
   dependencies, installs the themes, runs the database migrations and
   compiles the assets.
3. Restart the application server and the
   [daemons]({{ page.baseurl }}/docs/installing/cron_and_daemons/).

Before you deploy a new release, read the
[upgrading guide]({{ page.baseurl }}/docs/running/upgrading/) and the
[`CHANGES.md`](https://github.com/mysociety/alaveteli/blob/master/doc/CHANGES.md)
document. A release can need more steps.

## Keep files between deployments

Some files are not in git. If you deploy each release into a new directory,
copy these files or link to them from a shared directory:

* `config/general.yml`, `config/database.yml` and `config/storage.yml`
* `config/master.key` and `config/credentials.yml.enc`
* the `files`, `cache` and `log` directories
* the Xapian search index in `lib/acts_as_xapian/xapiandbs`

`script/rails-post-deploy` can make these links for you. Set
[`SHARED_FILES_PATH`]({{ page.baseurl }}/docs/customising/config/#shared_files_path),
[`SHARED_FILES`]({{ page.baseurl }}/docs/customising/config/#shared_files) and
[`SHARED_DIRECTORIES`]({{ page.baseurl }}/docs/customising/config/#shared_directories)
in `general.yml`.

## If something goes wrong

Back up the database before you deploy. If a deployment goes wrong, restore
the database backup. Then check out the release tag that you used before and
run `script/rails-post-deploy` again. Read the
[`CHANGES.md`](https://github.com/mysociety/alaveteli/blob/master/doc/CHANGES.md)
document first, because some releases cannot be rolled back. For example, you
cannot roll back from 0.47.0.0 to 0.46.8.0 after you encrypt the two factor
authentication secrets.
