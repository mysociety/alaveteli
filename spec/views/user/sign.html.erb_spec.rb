require 'spec_helper'

RSpec.describe 'user/sign' do
  describe 'when a not logged in user is redirected while trying to track a request' do
    before do
      html_title = "test's \"title\" of many HTML tags &c"
      @rendered_title = 'test&#39;s &quot;title&quot; of many HTML tags &amp;c'
      request = FactoryBot.create(:info_request, title: html_title)
      tracker = FactoryBot.create(:request_update_track,
                                  info_request: request,
                                  track_medium: 'email_daily',
                                  track_query: 'test')
      redirect = PostRedirect.create(uri: '/request/test',
                                     post_params: {},
                                     reason_params: tracker.params)
      assign :post_redirect, redirect
    end

    it 'should show the first form for describing the state of the request' do
      render
      expect(response).
        to match("To follow the request &#39;#{@rendered_title}&#39;")
    end
  end
end
