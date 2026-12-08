require 'spec_helper'
require 'integration/alaveteli_dsl'

RSpec.describe 'Sidekiq web' do
  it 'is not found for a visitor' do
    expect { visit '/sidekiq' }.
      to raise_error(ApplicationController::RouteNotFound)
  end

  it 'is shown to an admin' do
    using_session(login(FactoryBot.create(:admin_user))) do
      visit '/sidekiq'
      expect(page.status_code).to eq(200)
    end
  end

  context 'when admins must use two factor auth' do
    before do
      allow(AlaveteliConfiguration).
        to receive(:enable_two_factor_auth).and_return(true)
      AdminController.require_two_factor_auth = true
    end

    after do
      AdminController.require_two_factor_auth = false
    end

    it 'is not found for an admin without two factor auth' do
      using_session(login(FactoryBot.create(:admin_user))) do
        expect { visit '/sidekiq' }.
          to raise_error(ApplicationController::RouteNotFound)
      end
    end
  end
end
