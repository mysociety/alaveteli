require 'spec_helper'

RSpec.describe 'admin_general/_to_do_list' do
  describe 'with more than 20 items' do
    before do
      controller.request.path_parameters.merge!(
        controller: 'admin_general', action: 'index'
      )
      bodies = FactoryBot.create_list(:blank_email_public_body, 21)
      render template: 'admin_general/_to_do_list',
             locals: { id: 'blank-contacts',
                       parent: 'authority-things-to-do',
                       items: PublicBody.where(id: bodies),
                       label: 'Find missing FOI email' }
    end

    it 'shows the count of all items' do
      expect(rendered).to have_css('.label', text: '21')
    end

    it 'lists the first 20 items' do
      expect(rendered).to have_css('#blank-contacts tbody > tr', count: 20)
    end

    it 'links to the next page of this list' do
      expect(rendered).to have_link(
        '2', href: '/admin?list=blank-contacts&page=2#blank-contacts'
      )
    end
  end

  describe 'handling requests in an admin_required state' do
    let(:items) { InfoRequest.where(id: request) }

    def render_errors(items)
      render template: 'admin_general/_to_do_list',
             locals: { id: 'error-messages',
                       parent: 'public-request-things-to-do',
                       items: items,
                       label: 'Fix these delivery and other errors' }
    end

    shared_examples_for 'showing requests in an error state' do
      it 'renders the error-messages section' do
        render_errors(items)
        expect(rendered).to include('Fix these delivery and other errors')
      end

      it 'shows the user message when there is one' do
        render_errors(items)
        expect(rendered).to include('Useful info')
      end

      context 'without user message' do
        let(:request) { FactoryBot.create(:blank_message_request) }

        it 'shows "None given"' do
          render_errors(items)
          expect(rendered).to include('None given')
        end
      end
    end

    context 'request marked by requester as containing an error' do
      let(:request) { FactoryBot.create(:error_message_request) }
      it_behaves_like 'showing requests in an error state'
    end

    context 'request reported by requester as requiring admin attention' do
      let(:request) { FactoryBot.create(:requires_admin_request) }
      it_behaves_like 'showing requests in an error state'
    end

    context 'someone used the "Report request" button to flag the request' do
      let(:request) { FactoryBot.create(:attention_requested_request) }
      it_behaves_like 'showing requests in an error state'

      it 'shows the reason given for the request being reported' do
        render_errors(items)
        expect(rendered).to include('Not a valid request')
      end

      it 'loads the last event once' do
        expect_any_instance_of(InfoRequest).
          to receive(:last_event).once.and_call_original
        render_errors(items)
      end
    end

    context 'the message send failed due to a network error' do
      let(:request) do
        FactoryBot.create(:failed_sent_request_event).info_request.tap do |r|
          r.update_column(:described_state, 'error_message')
        end
      end

      it 'describes an error message rather than a user message' do
        render_errors(items)
        expect(rendered).to include('Reason')
      end

      it 'shows the reason given for the failed send' do
        render_errors(items)
        expect(rendered).to include('Connection timed out')
      end
    end

    context 'comment reported as requiring admin attention' do
      let(:request) { FactoryBot.create(:error_message_request) }

      let(:comment) do
        FactoryBot.create(:attention_requested_comment,
                          reason: 'Annotation contains defamatory material',
                          message: request.last_event.params[:message],
                          info_request: request)
      end

      let(:items) { Comment.where(id: comment) }

      it_behaves_like 'showing requests in an error state'

      it 'shows the reason given for the comment being reported' do
        render_errors(items)
        expect(rendered).to include('Annotation contains defamatory material')
      end

      it 'shows the report of the comment, not a later event' do
        comment
        FactoryBot.create(:attention_requested_comment,
                          body: 'Another comment',
                          reason: 'Vexatious annotation',
                          message: 'Another report',
                          info_request: request)
        render_errors(items)
        expect(rendered).not_to include('Another report')
        expect(rendered).not_to include('Vexatious annotation')
      end

      it 'lists a comment flagged without a report' do
        flagged = FactoryBot.create(:comment, attention_requested: true)
        render_errors(Comment.where(id: flagged))
        expect(rendered).to include('None given')
      end
    end
  end
end
