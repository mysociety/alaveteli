require 'spec_helper'

RSpec.describe Admin::InsightsController, type: :controller, feature: :insights do
  let(:info_request) { FactoryBot.create(:info_request) }
  let(:insight) { FactoryBot.create(:insight, info_request: info_request) }

  describe 'GET #show' do
    it 'renders the show template' do
      get :show, params: { info_request_id: info_request, id: insight }
      expect(response).to render_template(:show)
    end
  end

  describe 'POST #create' do
    let(:message) { FactoryBot.create(:incoming_message, info_request:) }

    it 'queues automatic response detection for the message' do
      expect {
        post :create, params: {
          info_request_id: info_request, incoming_message_id: message
        }
      }.to have_enqueued_job(InsightJob).
        with(message, :automatic_response_detection)
    end

    it 'redirects to the request page' do
      post :create, params: {
        info_request_id: info_request, incoming_message_id: message
      }
      expect(response).to redirect_to(admin_request_path(info_request))
    end

    it 'refuses a message from another request' do
      other = FactoryBot.create(:incoming_message)
      expect {
        post :create, params: {
          info_request_id: info_request, incoming_message_id: other
        }
      }.to raise_error(ActiveRecord::RecordNotFound)
    end
  end

  describe 'DELETE #destroy' do
    let!(:insight_to_delete) do
      FactoryBot.create(:insight, info_request: info_request)
    end

    it 'destroys the insight' do
      expect {
        delete :destroy, params: {
          info_request_id: info_request, id: insight_to_delete
        }
      }.to change(Insight, :count).by(-1)
    end

    it 'redirects to the info request page' do
      delete :destroy, params: {
        info_request_id: info_request, id: insight_to_delete
      }
      expect(response).to redirect_to(admin_request_path(info_request))
    end
  end
end
