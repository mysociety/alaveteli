require 'spec_helper'

RSpec.describe Admin::InfoRequests::ProminenceController do
  let(:admin_user) { FactoryBot.create(:admin_user) }
  let(:pro_admin_user) { FactoryBot.create(:pro_admin_user) }

  before { sign_in(admin_user) }

  let(:info_request) { FactoryBot.create(:info_request) }

  describe 'PATCH #update' do
    let(:params) do
      {
        request_id: info_request.id,
        info_request: {
          prominence: 'hidden',
          prominence_reason: 'Contains personal information'
        }
      }
    end

    context 'on a successful update' do
      it 'assigns the request' do
        patch :update, params: params
        expect(assigns[:info_request]).to eq(info_request)
      end

      it 'updates the prominence' do
        patch :update, params: params
        expect(info_request.reload.prominence).to eq('hidden')
      end

      it 'updates the prominence_reason' do
        patch :update, params: params
        expect(info_request.reload.prominence_reason).
          to eq('Contains personal information')
      end

      it 'expires the request' do
        expect_any_instance_of(InfoRequest).to receive(:expire)
        patch :update, params: params
      end

      it 'sets a success notice' do
        patch :update, params: params
        expect(flash[:notice]).to eq('Prominence updated.')
      end

      it 'redirects to the request page' do
        patch :update, params: params
        expect(response).to redirect_to(
          admin_request_path(info_request)
        )
      end

      it 'logs an edit event' do
        allow(@controller).to receive(:admin_current_user).
          and_return('Admin user')

        patch :update, params: params

        info_request.reload
        last_event = info_request.info_request_events.last
        expect(last_event.event_type).to eq('edit')
        expect(last_event.params).to include(
          editor: 'Admin user',
          old_prominence: 'normal',
          prominence: 'hidden',
          old_prominence_reason: nil,
          prominence_reason: 'Contains personal information'
        )
      end
    end

    context 'when only hiding the request' do
      let(:params) do
        { request_id: info_request.id, info_request: { prominence: 'hidden' } }
      end

      it 'logs a hide event' do
        patch :update, params: params
        last_event = info_request.reload.info_request_events.last
        expect(last_event.event_type).to eq('hide')
      end
    end

    context 'on an unsuccessful update' do
      let(:params) do
        {
          request_id: info_request.id,
          info_request: {
            prominence: 'invalid_prominence',
            prominence_reason: 'Contains personal information'
          }
        }
      end

      it 'assigns the request' do
        patch :update, params: params
        expect(assigns[:info_request]).to eq(info_request)
      end

      it 'does not expire the request' do
        expect_any_instance_of(InfoRequest).not_to receive(:expire)
        patch :update, params: params
      end

      it 'sets an error flash' do
        patch :update, params: params
        expect(flash[:error]).to eq('Prominence is not included in the list')
      end

      it 'redirects to the request page' do
        patch :update, params: params
        expect(response).to redirect_to(
          admin_request_path(info_request)
        )
      end
    end

    context 'on resetting the prominence' do
      before do
        info_request.update!(prominence: 'hidden', prominence_reason: 'Private')
      end

      it 'resets the prominence and prominence_reason' do
        patch :update, params: params.merge(reset: true)
        info_request.reload
        expect(info_request.prominence).to eq('normal')
        expect(info_request.prominence_reason).to be_nil
      end
    end

    context 'if the request is embargoed', feature: :alaveteli_pro do
      before { info_request.create_embargo }

      context 'as non-pro admin' do
        it 'raises ActiveRecord::RecordNotFound' do
          expect {
            patch :update, params: params
          }.to raise_error ActiveRecord::RecordNotFound
        end
      end

      context 'as pro admin' do
        before { sign_in(pro_admin_user) }

        it 'updates the prominence' do
          patch :update, params: params
          expect(info_request.reload.prominence).to eq('hidden')
        end

        it 'redirects to the request page' do
          patch :update, params: params
          expect(response).to redirect_to(
            admin_request_path(info_request)
          )
        end
      end
    end
  end
end
