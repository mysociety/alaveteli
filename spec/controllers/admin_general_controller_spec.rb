require 'spec_helper'

RSpec.describe AdminGeneralController do
  describe "GET #index" do
    let(:admin_user) { FactoryBot.create(:admin_user) }
    let(:pro_admin_user) { FactoryBot.create(:pro_admin_user) }

    before do
      InfoRequest.destroy_all
    end

    it "should render the front page" do
      sign_in admin_user
      get :index
      expect(response).to render_template('index')
    end

    it 'assigns old unclassified requests' do
      @old_request = FactoryBot.create(:old_unclassified_request)
      sign_in admin_user
      get :index
      expect(assigns[:old_unclassified]).to eq([@old_request])
    end

    it 'orders old unclassified requests by latest response first' do
      older = FactoryBot.create(:old_unclassified_request)
      newer = FactoryBot.create(:old_unclassified_request)
      older.update_columns(last_public_response_at: 2.years.ago)
      newer.update_columns(last_public_response_at: 1.year.ago)
      sign_in admin_user
      get :index
      expect(assigns[:old_unclassified]).to eq([newer, older])
    end

    it 'assigns requests that require admin to the view' do
      requires_admin_request = FactoryBot.create(:requires_admin_request)
      sign_in admin_user
      get :index
      expect(assigns[:requires_admin_requests]).to eq([requires_admin_request])
    end

    it 'assigns requests that have error messages to the view' do
      error_message_request = FactoryBot.create(:error_message_request)
      sign_in admin_user
      get :index
      expect(assigns[:error_message_requests]).to eq([error_message_request])
    end

    it 'assigns requests flagged for admin attention to the view' do
      attention_requested_request = FactoryBot.create(
        :attention_requested_request
      )
      sign_in admin_user
      get :index
      expect(assigns[:attention_requests]).to eq([attention_requested_request])
    end

    it 'assigns messages sent to the holding pen to the view' do
      undeliverable = FactoryBot.
                        create(:incoming_message,
                               info_request: InfoRequest.holding_pen_request)
      sign_in admin_user
      get :index
      expect(assigns[:holding_pen_messages]).to eq([undeliverable])
    end

    it 'does not load all holding pen messages in the controller' do
      InfoRequest.holding_pen_request
      sign_in admin_user
      get :index
      expect(assigns[:holding_pen_messages]).not_to be_loaded
    end

    context 'when there are request tasks' do
      it 'assigns public_request_tasks to true' do
        undeliverable = FactoryBot.
                          create(:incoming_message,
                                 info_request: InfoRequest.holding_pen_request)
        sign_in admin_user
        get :index
        expect(assigns[:public_request_tasks]).to be true
      end
    end

    context 'when there are no request tasks' do
      it 'assigns public_request_tasks to false' do
        sign_in admin_user
        get :index
        expect(assigns[:public_request_tasks]).to be false
      end
    end

    it 'assigns blank contacts to the view' do
      blank_contact = FactoryBot.create(:blank_email_public_body)
      sign_in admin_user
      get :index
      expect(assigns[:blank_contacts]).to eq([blank_contact])
    end

    it 'orders blank contacts by most recently updated first' do
      older = FactoryBot.create(:blank_email_public_body)
      newer = FactoryBot.create(:blank_email_public_body)
      older.update_columns(updated_at: 1.day.ago)
      sign_in admin_user
      get :index
      expect(assigns[:blank_contacts]).to eq([newer, older])
    end

    it 'preloads blank contact translations' do
      FactoryBot.create(:blank_email_public_body)
      sign_in admin_user
      get :index
      expect(assigns[:blank_contacts].first.association(:translations)).
        to be_loaded
    end

    it 'assigns new body request to the view' do
      add_body_request = FactoryBot.create(:add_body_request)
      sign_in admin_user
      get :index
      expect(assigns[:new_body_requests]).to eq([add_body_request])
    end

    it 'assigns body update requests to the view' do
      update_body_request = FactoryBot.create(:update_body_request)
      sign_in admin_user
      get :index
      expect(assigns[:body_update_requests]).to eq([update_body_request])
    end

    it 'preloads body update request authority translations' do
      FactoryBot.create(:update_body_request)
      sign_in admin_user
      get :index
      public_body = assigns[:body_update_requests].first.public_body
      expect(public_body.association(:translations)).to be_loaded
    end

    context 'when there are more than 20 change requests' do
      render_views

      before do
        FactoryBot.create_list(:add_body_request, 21)
        FactoryBot.create_list(:update_body_request, 21)
        sign_in admin_user
        get :index
      end

      it 'lists the first 20 new body requests' do
        expect(response.body).to have_css('#new-authorities form', count: 20)
      end

      it 'lists the first 20 body update requests' do
        expect(response.body).
          to have_css('#update-authorities form', count: 20)
      end
    end

    context 'when showing the next page of new body requests' do
      render_views

      before do
        FactoryBot.create_list(:add_body_request, 21)
        FactoryBot.create(:update_body_request)
        sign_in admin_user
        get :index, params: { list: 'new-authorities', page: 2 }
      end

      it 'lists the new body requests on that page' do
        expect(response.body).to have_css('#new-authorities.in form', count: 1)
      end

      it 'keeps other lists closed' do
        expect(response.body).to have_css('#update-authorities:not(.in) form')
      end
    end

    context 'when there are authority tasks' do
      it 'assigns authority tasks to true' do
        update_body_request = FactoryBot.create(:update_body_request)
        sign_in admin_user
        get :index
        expect(assigns[:authority_tasks]).to be true
      end
    end

    context 'when there are no authority tasks' do
      it 'assigns authority tasks to false' do
        sign_in admin_user
        get :index
        expect(assigns[:authority_tasks]).to be false
      end
    end

    it 'assigns comments requiring attention to the view' do
      comment = FactoryBot.create(:attention_requested_comment)
      sign_in admin_user
      get :index
      expect(assigns[:attention_comments]).to eq([comment])
    end

    it 'orders comments requiring attention by latest update first' do
      older = FactoryBot.create(:attention_requested_comment)
      newer = FactoryBot.create(:attention_requested_comment)
      older.update_columns(updated_at: 1.day.ago)
      sign_in admin_user
      get :index
      expect(assigns[:attention_comments]).to eq([newer, older])
    end

    it 'preloads the requests of comments requiring attention' do
      FactoryBot.create(:attention_requested_comment)
      sign_in admin_user
      get :index
      expect(assigns[:attention_comments].first.association(:info_request)).
        to be_loaded
    end

    context 'when there are comment tasks' do
      it 'assigns comment tasks to true' do
        comment = FactoryBot.create(:attention_requested_comment)
        sign_in admin_user
        get :index
        expect(assigns[:comment_tasks]).to be true
      end
    end

    context 'when there are no authority tasks' do
      it 'assigns authority tasks to false' do
        sign_in admin_user
        get :index
        expect(assigns[:comment_tasks]).to be false
      end
    end

    context 'when there is nothing to do' do
      it 'assigns nothing to do to true' do
        sign_in admin_user
        get :index
        expect(assigns[:nothing_to_do]).to be true
      end
    end

    context 'when there is something to do' do
      it 'assigns nothing to do to false' do
        comment = FactoryBot.create(:attention_requested_comment)
        sign_in admin_user
        get :index
        expect(assigns[:nothing_to_do]).to be false
      end
    end

    context 'when the user is not a pro admin' do
      context 'when pro is enabled' do
        it 'does not assign embargoed requests that require admin to the view' do
          with_feature_enabled(:alaveteli_pro) do
            requires_admin_request = FactoryBot.create(:requires_admin_request)
            requires_admin_request.create_embargo
            sign_in admin_user
            get :index
            expect(assigns[:requires_admin_requests]).to eq([])
            expect(assigns[:embargoed_requires_admin_requests]).to be nil
          end
        end

        it 'does not assign embargoed requests that have error messages to the view' do
          with_feature_enabled(:alaveteli_pro) do
            error_message_request = FactoryBot.create(:error_message_request)
            error_message_request.create_embargo
            sign_in admin_user
            get :index
            expect(assigns[:error_message_requests]).to eq([])
            expect(assigns[:embargoed_error_message_requests]).to be nil
          end
        end

        it 'does not assign embargoed requests flagged for admin attention to the view' do
          with_feature_enabled(:alaveteli_pro) do
            attention_requested_request = FactoryBot.create(
              :attention_requested_request
            )
            attention_requested_request.create_embargo
            sign_in admin_user
            get :index
            expect(assigns[:attention_requests]).to eq([])
            expect(assigns[:embargoed_attention_requests]).to be nil
          end
        end
      end

      it 'does not assign embargoed requests that require admin to the view' do
        requires_admin_request = FactoryBot.create(:requires_admin_request)
        requires_admin_request.create_embargo
        sign_in admin_user
        get :index
        expect(assigns[:requires_admin_requests]).to eq([])
        expect(assigns[:embargoed_requires_admin_requests]).to be nil
      end

      it 'does not assign embargoed requests that have error messages to the view' do
        error_message_request = FactoryBot.create(:error_message_request)
        error_message_request.create_embargo
        sign_in admin_user
        get :index
        expect(assigns[:error_message_requests]).to eq([])
        expect(assigns[:embargoed_error_message_requests]).to be nil
      end

      it 'does not assign embargoed requests flagged for admin attention to
          the view' do
        attention_requested_request =
          FactoryBot.create(:attention_requested_request)
        attention_requested_request.create_embargo
        sign_in admin_user
        get :index
        expect(assigns[:attention_requests]).to eq([])
        expect(assigns[:embargoed_attention_requests]).to be nil
      end
    end

    context 'when the user is a pro admin and pro is enabled' do
      it 'assigns embargoed requests that require admin to the view' do
        with_feature_enabled(:alaveteli_pro) do
          requires_admin_request = FactoryBot.create(:requires_admin_request)
          requires_admin_request.create_embargo
          sign_in pro_admin_user
          get :index
          expect(assigns[:embargoed_requires_admin_requests]).
            to eq([requires_admin_request])
        end
      end

      it 'assigns embargoed requests that have error messages to the view' do
        with_feature_enabled(:alaveteli_pro) do
          error_message_request = FactoryBot.create(:error_message_request)
          error_message_request.create_embargo
          sign_in pro_admin_user
          get :index
          expect(assigns[:embargoed_error_message_requests]).
            to eq([error_message_request])
        end
      end

      it 'assigns embargoed requests flagged for admin attention to the view' do
        with_feature_enabled(:alaveteli_pro) do
          attention_requested_request =
            FactoryBot.create(:attention_requested_request)
          attention_requested_request.create_embargo
          sign_in pro_admin_user
          get :index
          expect(assigns[:embargoed_attention_requests]).
            to eq([attention_requested_request])
        end
      end

      context 'when there is nothing to do' do
        it 'assigns nothing to do to true' do
          sign_in pro_admin_user
          get :index
          expect(assigns[:nothing_to_do]).to be true
        end
      end

      context 'when there is something to do' do
        it 'assigns nothing to do to false' do
          with_feature_enabled(:alaveteli_pro) do
            attention_requested_request =
              FactoryBot.create(:attention_requested_request)
            attention_requested_request.create_embargo
            sign_in pro_admin_user
            get :index
            expect(assigns[:nothing_to_do]).to be false
          end
        end
      end
    end
  end

  describe 'GET #timeline' do
    before do
      info_request = FactoryBot.create(:info_request)
      public_body = FactoryBot.create(:public_body)
      @first_request_event = info_request.log_event('edit', {})
      public_body.name = 'Changed name'
      public_body.save!
      @first_public_body_version = public_body.versions.latest
      @second_request_event = info_request.log_event('edit', {})
      public_body.name = 'Changed name again'
      public_body.save!
      public_body.reload
      @second_public_body_version = public_body.versions.latest
      get :timeline, params: { all: 1 }
    end

    it 'assigns an array of events in order of descending date to the view' do
      expect(assigns[:events].first.first).to eq(@second_public_body_version)
      expect(assigns[:events].second.first).to eq(@second_request_event)
      expect(assigns[:events].third.first).to eq(@first_public_body_version)
      expect(assigns[:events].fourth.first).to eq(@first_request_event)
    end

    it 'sets the title appropriately' do
      expect(assigns[:events_title]).to eq("All events in the last 2 days")
    end

    context 'when start_date is set' do
      before do
        get :timeline, params: { all: 1, start_date: Time.utc(1970, 1, 1) }
      end

      it 'sets the title appropriately' do
        expect(assigns[:events_title]).to eq("All events, all time")
      end
    end

    context 'when event_type is info_request_event' do
      before do
        get :timeline, params: { all: 1, event_type: 'info_request_event' }
      end

      it 'assigns an array of info request events in order of descending
          date to the view' do
        expect(assigns[:events].first.first).to eq(@second_request_event)
        expect(assigns[:events].second.first).to eq(@first_request_event)
      end

      it 'sets the title appropriately' do
        expect(assigns[:events_title]).to eq(
          "Request events in the last 2 days"
        )
      end
    end

    context 'when event_type is authority_change' do
      before do
        get :timeline, params: { all: 1, event_type: 'authority_change' }
      end

      it 'assigns an array of public body versions in order of descending
          date to the view' do
        expect(assigns[:events].first.first).to eq(@second_public_body_version)
        expect(assigns[:events].second.first).to eq(@first_public_body_version)
      end

      it 'sets the title appropriately' do
        expect(assigns[:events_title]).to eq(
          "Authority changes in the last 2 days"
        )
      end
    end
  end

  describe 'GET #stats' do
    it 'assigns the number of public bodies to the view' do
      get :stats
      expect(assigns[:public_body_count]).to eq PublicBody.count
    end

    it 'assigns the number of requests to the view' do
      get :stats
      expect(assigns[:info_request_count]).to eq InfoRequest.count
    end

    it 'assigns the number of users to the view' do
      get :stats
      expect(assigns[:user_count]).to eq User.count
    end

    it 'assigns the number of tracks to the view' do
      get :stats
      expect(assigns[:track_thing_count]).to eq TrackThing.count
    end

    it 'assigns the number of comments to the view' do
      get :stats
      expect(assigns[:comment_count]).to eq Comment.count
    end

    it 'assigns a Hash with grouped counts of requests by state to the view' do
      InfoRequest.destroy_all

      8.times { FactoryBot.create(:successful_request) }
      2.times { FactoryBot.create(:info_request) }
      FactoryBot.create(:attention_requested_request)

      get :stats
      expect(assigns[:request_by_state]).
        to eq({ 'successful' => 8,
                'waiting_response' => 2,
                'attention_requested' => 1 })
    end

    it 'assigns a Hash with grouped counts of tracks by type to the view' do
      TrackThing.destroy_all

      FactoryBot.create(:search_track)
      2.times { FactoryBot.create(:public_body_track) }
      4.times { FactoryBot.create(:request_update_track) }
      6.times { FactoryBot.create(:successful_request_track) }
      7.times { FactoryBot.create(:new_request_track) }

      get :stats
      expect(assigns[:tracks_by_type]).
        to eq({
          "search_query" => 1,
          "public_body_updates" => 2,
          "request_updates" => 4,
          "all_successful_requests" => 6,
          "all_new_requests" => 7 })
    end
  end
end
