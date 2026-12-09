require 'spec_helper'

RSpec.describe Sitemap do
  include Rails.application.routes.url_helpers

  let(:urls) do
    [].tap do |collected|
      subject.each_url { |path, options| collected << [path, options] }
    end
  end

  def paths
    urls.map(&:first)
  end

  def options_for(path)
    urls.find { |url_path, _| url_path == path }.last
  end

  describe '.enabled?' do
    subject { described_class.enabled? }

    context 'when enabled (the default)' do
      it { is_expected.to eq(true) }
    end

    context 'when disabled' do
      around do |example|
        described_class.enabled = false
        example.run
        described_class.enabled = true
      end

      it { is_expected.to eq(false) }
    end
  end

  describe '.path_for' do
    it 'leaves the index uncompressed so it can be served at /sitemap.xml' do
      expect(described_class.path_for.basename.to_s).to eq 'sitemap.xml'
    end

    it 'compresses the sitemaps the index points at' do
      expect(described_class.path_for(2).basename.to_s).to eq 'sitemap2.xml.gz'
    end
  end

  describe '.url' do
    it 'is absolute, as the sitemap protocol requires' do
      allow(AlaveteliConfiguration).
        to receive(:domain).and_return('example.com')
      allow(AlaveteliConfiguration).
        to receive(:force_ssl).and_return(true)
      expect(described_class.url).to eq 'https://example.com/sitemap.xml'
    end
  end

  describe '#each_url' do
    it 'includes a searchable request' do
      info_request = FactoryBot.create(:info_request)
      expect(paths).to include "/request/#{info_request.url_title}"
    end

    it 'excludes an embargoed request' do
      info_request = FactoryBot.create(:info_request, :embargoed)
      expect(paths).to_not include "/request/#{info_request.url_title}"
    end

    # backpage means "public, but keep it out of search engines", so listing it
    # in a sitemap would contradict the X-Robots-Tag the page already sends.
    it 'excludes a backpage request' do
      info_request = FactoryBot.create(:info_request, :backpage)
      expect(paths).to_not include "/request/#{info_request.url_title}"
    end

    it 'excludes a hidden request' do
      info_request = FactoryBot.create(:info_request, :hidden)
      expect(paths).to_not include "/request/#{info_request.url_title}"
    end

    it 'excludes a requester only request' do
      info_request = FactoryBot.create(:info_request, :requester_only)
      expect(paths).to_not include "/request/#{info_request.url_title}"
    end

    it 'dates a request by its last event' do
      info_request = FactoryBot.create(:info_request)
      expect(options_for(show_request_path(info_request.url_title))[:lastmod]).
        to eq info_request.last_event_time
    end

    it 'falls back to the update time when a request has logged no events' do
      info_request = FactoryBot.create(:info_request)
      info_request.update_column(:last_event_time, nil)

      expect(options_for(show_request_path(info_request.url_title))[:lastmod]).
        to be_within(1.second).of(info_request.updated_at)
    end

    it 'includes a visible authority' do
      public_body = FactoryBot.create(:public_body)
      expect(paths).to include "/body/#{public_body.url_name}"
    end

    it 'dates an authority by its update time' do
      public_body = FactoryBot.create(:public_body)
      path = show_public_body_path(url_name: public_body.url_name)
      expect(options_for(path)[:lastmod]).
        to be_within(1.second).of(public_body.updated_at)
    end

    # Their pages still hold historic requests worth indexing.
    it 'includes a defunct authority' do
      public_body = FactoryBot.create(:public_body, :defunct)
      expect(paths).to include "/body/#{public_body.url_name}"
    end

    it 'includes an authority category' do
      FactoryBot.create(:category, :public_body, category_tag: 'council')
      expect(paths).to include list_public_bodies_by_tag_path(tag: 'council')
    end

    it 'excludes an authority category heading' do
      FactoryBot.create(:category, :public_body, category_tag: nil)
      expect(paths).to_not include '/body/list/'
    end

    it 'includes a request category' do
      FactoryBot.create(:category, :info_request, category_tag: 'climate')
      expect(paths).to include request_list_path(tag: 'climate')
    end

    it 'excludes a request category heading' do
      FactoryBot.create(:category, :info_request, category_tag: nil)
      expect(paths).to_not include '/list/'
    end

    it 'excludes the internal admin authority' do
      public_body = PublicBody.internal_admin_body
      expect(paths).to_not include "/body/#{public_body.url_name}"
    end

    it 'includes the static pages worth indexing' do
      expect(paths).to include '/browse', '/list', '/body', '/help/about'
    end

    it 'includes the statistics page when enabled' do
      allow(AlaveteliConfiguration).
        to receive(:public_body_statistics_page).and_return(true)
      expect(paths).to include statistics_path
    end

    it 'excludes the statistics page when disabled' do
      allow(AlaveteliConfiguration).
        to receive(:public_body_statistics_page).and_return(false)
      expect(paths).to_not include statistics_path
    end

    it 'includes the ATI network showcase when enabled' do
      expect(paths).to include ati_network_showcase_path
    end

    it 'excludes the ATI network showcase when disabled' do
      AtiNetworkController.showcase_enabled = false
      expect(paths).to_not include ati_network_showcase_path
    ensure
      AtiNetworkController.showcase_enabled = true
    end

    it 'includes the blog when enabled' do
      allow(Blog).to receive(:enabled?).and_return(true)
      expect(paths).to include blog_path
    end

    it 'excludes the blog when disabled' do
      allow(Blog).to receive(:enabled?).and_return(false)
      expect(paths).to_not include blog_path
    end

    it 'includes the pro pages when pro is enabled', feature: :alaveteli_pro do
      expect(paths).to include account_request_index_path,
                               help_pro_path,
                               pro_page_path('journalists'),
                               pro_page_path('campaigners'),
                               pro_page_path('researchers')
    end

    it 'excludes the pro pages when pro is disabled',
       feature: { alaveteli_pro: false } do
      expect(paths.grep(%r{/pro\b})).to be_empty
    end

    it 'excludes pages which robots.txt disallows' do
      expect(paths.grep(%r{/search|/profile|/feed})).to be_empty
    end
  end
end
