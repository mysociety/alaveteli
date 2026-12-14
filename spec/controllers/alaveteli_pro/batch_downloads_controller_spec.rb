require 'spec_helper'
require 'cancan/matchers'

RSpec.describe AlaveteliPro::BatchDownloadsController, type: :controller do
  describe 'GET #show' do
    def show(id: '1', format: 'abc')
      get :show, params: { info_request_batch_id: id, format: format }
    end

    context 'without a signed-in user' do
      it 'redirects to the login form' do
        show
        expect(response).
          to redirect_to(signin_path(token: PostRedirect.last.token))
      end
    end

    context 'with a signed-in non-pro user' do
      let(:user) { FactoryBot.create(:user) }
      let(:batch) { FactoryBot.create(:info_request_batch, user: user) }

      before do
        sign_in user
        allow(controller).to receive(:current_user).and_return(user)
      end

      it { is_expected.to_not be_able_to(:download, batch) }

      it 'denies access to their own batch' do
        expect { show(id: batch.id) }.to raise_error(CanCan::AccessDenied)
      end
    end

    context 'with a signed-in pro user' do
      let(:pro_user) { FactoryBot.create(:pro_user) }

      before do
        sign_in pro_user
        allow(controller).to receive(:current_user).and_return(pro_user)
      end

      context 'when info_request_batch does not exist' do
        it { is_expected.to_not be_able_to(:download, nil) }

        it 'raise 404' do
          expect { show }.to raise_error(ActiveRecord::RecordNotFound)
        end
      end

      context 'when info_request_batch owned by someone else' do
        let(:other_user) { FactoryBot.create(:user) }
        let(:batch) { FactoryBot.create(:info_request_batch, user: other_user) }

        it { is_expected.to_not be_able_to(:download, batch) }

        it 'denies access' do
          expect { show(id: batch.id) }.to raise_error(CanCan::AccessDenied)
        end
      end

      context 'when authorised to download' do
        let(:batch) { FactoryBot.create(:info_request_batch, user: pro_user) }

        before do
          # stub database calls
          allow(InfoRequestBatch).to receive(:find).and_return(batch)
        end

        it { is_expected.to be_able_to(:download, batch) }

        context 'when HTML format' do
          it 'raise unknown format error' do
            expect { show(format: 'html') }.to raise_error(
              ActionController::UnknownFormat
            )
          end
        end

        context 'when ZIP format' do
          let(:batch) do
            FactoryBot.create(
              :info_request_batch, user: pro_user, title: 'Batch Request'
            )
          end

          let(:filename) do
            "batch-#{batch.id}-batch_request-export-2019-11-18-103000.zip"
          end

          before do
            travel_to Time.utc(2019, 11, 18, 10, 30)

            # stub service calls - testing stream content is hard :(
            allow(InfoRequest::Export::ZipMany).to receive(:new).
              with(
                batch.info_requests,
                ability: controller.current_ability,
                filename: filename
              ).
              and_return(double(:zip, name: 'NAME', stream: []))

            show(format: 'zip')
          end

          after { travel_back }

          it 'is a successful request' do
            expect(response).to be_successful
          end

          it 'returns content disposition' do
            expect(response.header['Content-Disposition']).to(
              eq 'attachment; filename="NAME"; filename*=UTF-8\'\'NAME'
            )
          end

          it 'returns CSV content type' do
            expect(response.header['Content-Type']).to include 'application/zip'
          end

          it 'sets other headers' do
            expect(response.header['Last-Modified']).to_not be_nil
            expect(response.header['X-Accel-Buffering']).to eq 'no'
          end
        end

        context 'when CSV format' do
          let(:batch) do
            FactoryBot.create(
              :info_request_batch, user: pro_user, title: 'Batch Request'
            )
          end

          let(:filename) do
            "batch-#{batch.id}-batch_request-dashboard-2019-11-18-103000.csv"
          end

          before do
            travel_to Time.utc(2019, 11, 18, 10, 30)

            # stub service calls
            allow(InfoRequest::Export::Csv).to receive(:new).
              with(batch.info_requests).
              and_return(double(:csv, to_csv: 'CSV_DATA'))

            show(format: 'csv')
          end

          after { travel_back }

          it 'is a successful request' do
            expect(response).to be_successful
          end

          it 'returns CSV data' do
            expect(response.body).to eq 'CSV_DATA'
          end

          it 'returns content disposition' do
            expect(response.header['Content-Disposition']).to(
              eq "attachment; filename=\"#{filename}\"; " \
                 "filename*=UTF-8''#{filename}"
            )
          end

          it 'returns CSV content type' do
            expect(response.header['Content-Type']).to include 'text/csv'
          end
        end
      end
    end

    context 'with a signed-in admin user' do
      let(:admin_user) { FactoryBot.create(:admin_user) }

      before do
        sign_in admin_user
        allow(controller).to receive(:current_user).and_return(admin_user)
      end

      context 'when info_request_batch owned by someone else' do
        let(:batch) { FactoryBot.create(:info_request_batch) }

        before do
          # stub database calls
          allow(InfoRequestBatch).to receive(:find).and_return(batch)
        end

        it { is_expected.to be_able_to(:download, batch) }

        context 'when ZIP format' do
          before do
            # stub service calls - testing stream content is hard :(
            allow(InfoRequest::Export::ZipMany).to receive(:new).
              with(
                batch.info_requests,
                hash_including(ability: controller.current_ability)
              ).
              and_return(double(:zip, name: 'NAME', stream: []))

            show(format: 'zip')
          end

          it 'is a successful request' do
            expect(response).to be_successful
          end
        end

        context 'when CSV format' do
          before do
            # stub service calls
            allow(InfoRequest::Export::Csv).to receive(:new).
              with(batch.info_requests).
              and_return(double(:csv, to_csv: 'CSV_DATA'))

            show(format: 'csv')
          end

          it 'is a successful request' do
            expect(response).to be_successful
          end
        end
      end

      context 'when info_request_batch is embargoed' do
        let(:batch) { FactoryBot.create(:info_request_batch, :embargoed) }

        it { is_expected.to_not be_able_to(:download, batch) }

        it 'denies access' do
          expect { show(id: batch.id) }.to raise_error(CanCan::AccessDenied)
        end
      end
    end

    context 'with a signed-in pro admin user' do
      let(:pro_admin_user) { FactoryBot.create(:pro_admin_user) }

      before do
        sign_in pro_admin_user
        allow(controller).to receive(:current_user).and_return(pro_admin_user)
      end

      context 'when info_request_batch is embargoed' do
        let(:batch) { FactoryBot.create(:info_request_batch, :embargoed) }

        it { is_expected.to be_able_to(:download, batch) }
      end
    end
  end
end
