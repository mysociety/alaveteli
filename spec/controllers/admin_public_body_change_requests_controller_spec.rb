require 'spec_helper'

RSpec.describe AdminPublicBodyChangeRequestsController do
  let(:addition) { FactoryBot.create(:body_addition) }

  describe 'GET #index' do
    let!(:open_update) { FactoryBot.create(:body_update) }
    let!(:open_addition) { FactoryBot.create(:body_addition) }

    let!(:closed_update) do
      FactoryBot.create(:body_update, is_open: false)
    end

    let!(:closed_addition) do
      FactoryBot.create(:body_addition, is_open: false)
    end

    it 'defaults to the updates tab' do
      get :index
      expect(assigns[:tab]).to eq('updates')
    end

    it 'ignores unknown tabs' do
      get :index, params: { tab: 'unknown' }
      expect(assigns[:tab]).to eq('updates')
    end

    it 'lists open update requests on the updates tab' do
      get :index, params: { tab: 'updates' }
      expect(assigns[:change_requests]).to match_array([open_update])
    end

    it 'lists open addition requests on the additions tab' do
      get :index, params: { tab: 'additions' }
      expect(assigns[:change_requests]).to match_array([open_addition])
    end

    it 'lists all closed requests on the closed tab' do
      get :index, params: { tab: 'closed' }
      expect(assigns[:change_requests]).
        to match_array([closed_update, closed_addition])
    end

    it 'counts the open requests for each tab' do
      FactoryBot.create(:body_update)
      get :index
      expect(assigns[:open_counts]).to eq('updates' => 2, 'additions' => 1)
    end

    it 'searches within the current tab', reindex_inline: true do
      FactoryBot.create(:body_addition, notes: 'Findme')
      match = FactoryBot.create(:body_update, notes: 'Findme')
      nomatch = FactoryBot.create(:body_addition, notes: 'Findme')
      get :index, params: { tab: 'updates', query: 'Findme' }
      expect(assigns[:change_requests]).to match_array([match])
    end
  end

  describe 'GET #edit' do
    it 'sets the page title for a full edit' do
      get :edit, params: { id: addition.id, full_edit: true }
      expect(assigns[:title]).to eq('Edit change request')
    end

    it 'sets the page title when closing the request' do
      get :edit, params: { id: addition.id }
      expect(assigns[:title]).to eq('Close change request')
    end

    it 'renders the edit template' do
      get :edit, params: { id: addition.id }
      expect(response).to render_template('edit')
    end
  end

  describe 'PUT #update' do
    before do
      post :update, params: params
    end

    context 'close and respond' do
      let(:params) do
        { id: addition.id,
          response: 'Thanks but no',
          subject: 'Your request' }
      end

      it 'closes the change request' do
        expect(addition.reload.open?).to eq(false)
      end

      it 'sends a response email to the user who requested the change' do
        deliveries = ActionMailer::Base.deliveries
        mail = deliveries.first

        expect(deliveries.size).to eq(1)
        expect(mail.subject).to eq('Your request')
        expect(mail.to).to eq([addition.get_user_email])
        expect(mail.body).to match(/Thanks but no/)
      end

      it 'notifies the admin the request is closed and user has been emailed' do
        msg =
          'The change request has been closed and the user has been notified'

        expect(flash[:notice]).to eq(msg)
      end

      it do
        is_expected.to redirect_to(admin_change_requests_path(tab: 'additions'))
      end
    end

    context 'close' do
      let(:params) do
        { id: addition.id }
      end

      it 'closes the change request' do
        expect(addition.reload.open?).to eq(false)
      end

      it 'no email is sent to the user who requested the change' do
        expect(ActionMailer::Base.deliveries).to be_empty
      end

      it 'notifies the admin the request is closed' do
        expect(flash[:notice]).to eq('The change request has been closed')
      end

      it do
        is_expected.to redirect_to(admin_change_requests_path(tab: 'additions'))
      end
    end

    context 'close an update request' do
      let(:update) { FactoryBot.create(:body_update) }

      let(:params) do
        { id: update.id }
      end

      it do
        is_expected.to redirect_to(admin_change_requests_path(tab: 'updates'))
      end
    end
  end
end
