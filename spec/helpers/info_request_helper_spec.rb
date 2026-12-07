require 'spec_helper'

RSpec.describe InfoRequestHelper do
  include InfoRequestHelper

  describe '#status_text' do
    let(:info_request) { FactoryBot.create(:info_request) }
    let(:body) { info_request.public_body }

    it 'requires an info_request argument' do
      expect { status_text }.to raise_error(ArgumentError)
    end

    it 'delegates the info_request argument for a valid status' do
      allow(info_request).to receive(:calculate_status).and_return('successful')
      expect(self).
        to receive(:send).
        with('status_text_successful', info_request, {})
      status_text(info_request)
    end

    it 'delegates the options for a valid status' do
      allow(info_request).to receive(:calculate_status).and_return('successful')
      opts = { is_owning_user: false }
      expect(self).
        to receive(:send).
        with('status_text_successful', info_request, opts)
      status_text(info_request, opts)
    end

    it 'delegates to the custom partial for an unknown status' do
      allow(info_request).to receive(:calculate_status).and_return('unknown')
      opts = { is_owning_user: false }
      expect(self).
        to receive(:custom_state_description).
        with(info_request, opts)
      status_text(info_request, opts)
    end

    context 'waiting_response' do
      it 'returns a description' do
        travel_to(Time.zone.parse('2014-12-31'))

        body_link = %Q(<a href="/body/#{ body.url_name }">#{ body.name }</a>)

        allow(info_request).
          to receive(:calculate_status).
          and_return("waiting_response")
        allow(info_request).
          to receive(:date_response_required_by).
          and_return(Time.zone.now)

        response_date = '<time datetime="2014-12-31T00:00:00Z" ' \
                        'title="2014-12-31 00:00:00 UTC">' \
                        'December 31, 2014</time>'

        expected = "Currently <strong>waiting for a response</strong> from " \
                   "#{ body_link }, they should respond promptly and " \
                   "normally no later than <strong>#{ response_date }" \
                   "</strong> (<a href=\"/help/requesting#" \
                   "quickly_response\">details</a>)."

        expect(status_text(info_request)).to eq(expected)

        travel_back
      end

      context 'the body is not subject to foi' do
        it 'links to the authorities section of the help page' do
          body.add_tag_if_not_already_present('foi_no')

          allow(info_request).
            to receive(:calculate_status).and_return("waiting_response")

          expected = "(<a href=\"/help/requesting#authorities\">" \
                     "details</a>)"

          expect(status_text(info_request)).to include(expected)
        end
      end
    end

    context 'waiting_response_overdue' do
      let(:body_link) do
        %Q(<a href="/body/#{ body.url_name }">#{ body.name }</a>)
      end

      it 'returns a description' do
        travel_to(Time.zone.parse('2014-12-31'))

        allow(info_request).
          to receive(:calculate_status).
          and_return("waiting_response_overdue")
        allow(info_request).
          to receive(:date_response_required_by).
          and_return(Time.zone.now)

        response_date = '<time datetime="2014-12-31T00:00:00Z" ' \
                        'title="2014-12-31 00:00:00 UTC">' \
                        'December 31, 2014</time>'

        expected = "Response to this request is <strong>delayed</strong>. " \
                   "By law, #{ body_link } should normally have responded " \
                   "<strong>promptly</strong> and by <strong>" \
                   "#{ response_date }</strong> " \
                   "(<a href=\"/help/requesting#quickly_response\">details</a>)"

        expect(status_text(info_request)).to eq(expected)

        travel_back
      end

      context 'the body is not subject to foi' do
        it 'the description does not describe a legal obligation to reply' do
          body.add_tag_if_not_already_present('foi_no')

          travel_to(Time.zone.parse('2014-12-31'))

          allow(info_request).
            to receive(:calculate_status).and_return("waiting_response_overdue")
          allow(info_request).
            to receive(:date_response_required_by).and_return(Time.zone.now)

          response_date = '<time datetime="2014-12-31T00:00:00Z" ' \
                          'title="2014-12-31 00:00:00 UTC">' \
                          'December 31, 2014</time>'

          expected = "Response to this request is <strong>delayed</strong>. " \
                     "Although not legally required to do so, we would have " \
                     "expected #{ body_link } to have responded by " \
                     "<strong>#{ response_date }</strong> " \
                     "(<a href=\"/help/requesting#authorities\">" \
                     "details</a>)"

          expect(status_text(info_request)).to eq(expected)

          travel_back
        end
      end
    end

    context 'waiting_response_very_overdue' do
      let(:body_link) do
        %Q(<a href="/body/#{ body.url_name }">#{ body.name }</a>)
      end

      it 'returns a description for an internal request' do
        travel_to(Time.zone.parse('2014-12-31'))

        allow(info_request).
          to receive(:calculate_status).
          and_return("waiting_response_very_overdue")
        allow(info_request).
          to receive(:date_response_required_by).
          and_return(Time.zone.now)

        response_date = '<time datetime="2014-12-31T00:00:00Z" ' \
                        'title="2014-12-31 00:00:00 UTC">' \
                        'December 31, 2014</time>'

        path = new_request_followup_path(
          info_request.url_title, internal_review: 1
        )
        expected = "Response to this request is <strong>long overdue" \
                   "</strong>. By law, under all circumstances, " \
                   "#{ body_link } should have responded by now " \
                   "(<a href=\"/help/requesting#quickly_response\">details" \
                   "</a>). You can <strong>complain</strong> by " \
                   "<a href=\"#{path}\">requesting an internal review</a>."

        expect(status_text(info_request)).to eq(expected)

        travel_back
      end

      context 'the body is not subject to foi' do
        it 'the description does not describe a legal obligation to reply' do
          body.add_tag_if_not_already_present('foi_no')

          travel_to(Time.zone.parse('2014-12-31'))

          allow(info_request).
            to receive(:calculate_status).
              and_return("waiting_response_very_overdue")

          allow(info_request).
            to receive(:date_response_required_by).and_return(Time.zone.now)

          response_date = '<time datetime="2014-12-31T00:00:00Z" ' \
                          'title="2014-12-31 00:00:00 UTC">' \
                          'December 31, 2014</time>'

          path = new_request_followup_path(
            info_request.url_title, internal_review: 1
          )
          expected = "Response to this request is <strong>long overdue" \
                     "</strong>. " \
                     "Although not legally required to do so, we would have " \
                     "expected #{ body_link } to have responded by now " \
                     "(<a href=\"/help/requesting#authorities\">details" \
                     "</a>). You can <strong>complain</strong> by " \
                     "<a href=\"#{path}\">requesting an internal review</a>."

          expect(status_text(info_request)).to eq(expected)

          travel_back
        end
      end

      context 'the body has no internal review' do
        it 'does not suggest complaining by internal review' do
          body.add_tag_if_not_already_present('no_internal_review')

          allow(info_request).
            to receive(:calculate_status).
              and_return("waiting_response_very_overdue")

          expect(status_text(info_request)).not_to include('internal review')
        end
      end

      it 'does not add a followup link for external requests' do
        travel_to(Time.zone.parse('2014-12-31'))

        body_link = %Q(<a href="/body/#{ body.url_name }">#{ body.name }</a>)

        allow(info_request).
          to receive(:calculate_status).
          and_return("waiting_response_very_overdue")
        allow(info_request).
          to receive(:date_response_required_by).
          and_return(Time.zone.now)
        allow(info_request).
          to receive(:is_external?).
          and_return(true)

        response_date = '<time datetime="2014-12-31T00:00:00Z" ' \
                        'title="2014-12-31 00:00:00 UTC">' \
                        'December 31, 2014</time>'

        expected = "Response to this request is <strong>long overdue" \
                   "</strong>. By law, under all circumstances, " \
                   "#{ body_link } should have responded by now " \
                   "(<a href=\"/help/requesting#quickly_response\">details" \
                   "</a>)."

        expect(status_text(info_request)).to eq(expected)

        travel_back
      end
    end

    context 'not_held' do
      it 'returns a description' do
        body_link = %Q(<a href="/body/#{ body.url_name }">#{ body.name }</a>)

        allow(info_request).to receive(:calculate_status).and_return("not_held")

        expected = "#{ body_link } <strong>did not have</strong> the " \
                   "information requested."

        expect(status_text(info_request)).to eq(expected)
      end
    end

    context 'rejected' do
      it 'returns a description' do
        body_link = %Q(<a href="/body/#{ body.url_name }">#{ body.name }</a>)

        allow(info_request).to receive(:calculate_status).and_return("rejected")

        expected = "The request was <strong>refused</strong> by #{ body_link }."

        expect(status_text(info_request)).to eq(expected)
      end
    end

    context 'successful' do
      it 'returns a description' do
        expected = 'The request was <strong>successful</strong>.'
        allow(info_request).
          to receive(:calculate_status).
          and_return("successful")
        expect(status_text(info_request)).to eq(expected)
      end
    end

    context 'partially_successful' do
      it 'returns a description' do
        expected = 'The request was <strong>partially successful</strong>.'
        allow(info_request).
          to receive(:calculate_status).
          and_return("partially_successful")
        expect(status_text(info_request)).to eq(expected)
      end
    end

    context 'waiting_clarification' do
      before do
        allow(info_request).
          to receive(:calculate_status).
          and_return("waiting_clarification")
      end

      it 'returns a description for the request owner' do
        allow(info_request).
          to receive(:get_last_public_response).
          and_return(nil)

        path = new_request_followup_path(info_request.url_title)
        expected = "#{ body.name } is <strong>waiting for your clarification" \
                   "</strong>. Please <a href=\"#{path}\">send a follow up " \
                   "message</a>."

        actual = status_text(info_request, is_owning_user: true)

        expect(actual).to eq(expected)
      end

      it 'returns a description for internal requests' do
        user = info_request.user

        user_link = "<a href=\"/user/#{user.url_name}\">#{user.name}</a>"
        sign_in_link = '<a href="/profile/sign_in?r=%2Frequest%2Fexample">' \
                       'sign in</a>'

        expected = "The request is <strong>waiting for clarification" \
                   "</strong>. If you are #{ user_link }, please " \
                   "#{ sign_in_link } to send a follow up message."

        actual = status_text(info_request,
                             is_owning_user: false,
                             redirect_to: '/request/example')

        expect(actual).to eq(expected)
      end

      it 'does not add a followup link for external requests' do
        allow(info_request).to receive(:is_external?).and_return(true)
        expected = 'The request is <strong>waiting for clarification</strong>.'
        actual = status_text(info_request, is_owning_user: false)
        expect(actual).to eq(expected)
      end

      it 'requires an is_owning_user option' do
        expect {
          status_text(info_request)
        }.to raise_error(KeyError)
      end

      it 'requires a redirect_to option' do
        expect {
          status_text(info_request, is_owning_user: false)
        }.to raise_error(KeyError)
      end
    end

    context 'gone_postal' do
      it 'returns a description' do
        allow(info_request).
          to receive(:calculate_status).
          and_return("gone_postal")
        expected = 'The authority would like to / has <strong>responded by ' \
                   'postal mail</strong> to this request.'
        expect(status_text(info_request)).to eq(expected)
      end
    end

    context 'internal_review' do
      it 'returns a description' do
        allow(info_request).
          to receive(:calculate_status).
          and_return("internal_review")
        expected = "Waiting for an <strong>internal review</strong> by " \
                   "<a href=\"/body/#{ body.url_name }\">#{ body.name }</a> " \
                   "of their handling of this request."
        expect(status_text(info_request)).to eq(expected)
      end
    end

    context 'error_message' do
      it 'returns a description' do
        allow(info_request).
          to receive(:public_body).and_return(double(url_name: 'foo'))

        allow(info_request).
          to receive(:calculate_status).and_return('error_message')

        expected = 'There was a <strong>delivery error</strong> or similar, ' \
                   'which needs fixing by the Alaveteli team. Can you help ' \
                   'by <a href="/change_request/new/foo">finding updated ' \
                   'contact details</a>?'

        expect(status_text(info_request)).to eq(expected)
      end
    end

    context 'requires_admin' do
      it 'returns a description' do
        allow(info_request).
          to receive(:calculate_status).
          and_return("requires_admin")
        expected = 'This request has had an unusual response, and <strong>' \
                   'requires attention</strong> from the Alaveteli team.'
        expect(status_text(info_request)).to eq(expected)
      end
    end

    context 'user_withdrawn' do
      it 'returns a description' do
        allow(info_request).
          to receive(:calculate_status).
          and_return("user_withdrawn")
        expected = 'This request has been <strong>withdrawn</strong> by the ' \
                   'person who made it. There may be an explanation in the ' \
                   'correspondence below.'
        expect(status_text(info_request)).to eq(expected)
      end
    end

    context 'attention_requested' do
      it 'returns a description' do
        allow(info_request).
          to receive(:calculate_status).
          and_return("attention_requested")
        expected = 'This request has been <strong>reported</strong> as ' \
                   'needing administrator attention.'
        expect(status_text(info_request)).to eq(expected)
      end
    end

    context 'vexatious' do
      it 'returns a description' do
        allow(info_request).
          to receive(:calculate_status).
          and_return("vexatious")
        expected = 'This request has been reviewed by an administrator ' \
                   'and is considered to be vexatious'
        expect(status_text(info_request)).to eq(expected)
      end
    end

    context 'not_foi' do
      it 'returns a description' do
        allow(info_request).to receive(:calculate_status).and_return("not_foi")
        expected = 'This request has been reviewed by an administrator ' \
                   'and is considered not to be an FOI request'
        expect(status_text(info_request)).to eq(expected)
      end
    end

    context 'awaiting_description' do
      before do
        allow(info_request).to receive(:awaiting_description).and_return(true)
      end

      shared_examples_for "when we can't ask the user to update the status" do
        context "when there's one new response" do
          it 'asks the user to answer the question' do
            expected = "We're waiting for " \
                       "#{user_link_for_request(info_request)} to read a " \
                       "recent response and update the status."
            expect(message).to eq(expected)
          end
        end

        context "when there's more than one new response" do
          it 'asks the user to answer the question' do
            expected = "We're waiting for " \
                       "#{user_link_for_request(info_request)} to read " \
                       "recent responses and update the status."
            expect(plural_message).to eq(expected)
          end
        end
      end

      context 'owning user' do
        context "when there's one new response" do
          it 'asks the user to answer the question' do
            expected = 'Please read the recent response and ' \
                       '<strong>update the status</strong> ' \
                       'so we know whether it contains useful ' \
                       'information.'
            actual = status_text(info_request,
                                 new_responses_count: 1,
                                 is_owning_user: true,
                                 render_to_file: false,
                                 old_unclassified: false)
            expect(actual).to eq(expected)
          end
        end

        context "when there's more than one new response" do
          it 'asks the user to answer the question' do
            expected = 'Please read the recent responses and ' \
                       '<strong>update the status</strong> ' \
                       'so we know whether they contain useful ' \
                       'information.'
            actual = status_text(info_request,
                                 new_responses_count: 3,
                                 is_owning_user: true,
                                 render_to_file: false,
                                 old_unclassified: true)
            expect(actual).to eq(expected)
          end
        end
      end

      context 'old, unclassified request' do
        context "when there's one new response" do
          it 'asks the user to answer the question' do
            expected = "This request has an <strong>unknown status</strong>. " \
                       "We're waiting for someone to read a recent response " \
                       "and update the status accordingly. Perhaps " \
                       "<strong>you</strong> might like to help out by doing " \
                       "that?"
            actual = status_text(info_request,
                                 new_responses_count: 1,
                                 is_owning_user: false,
                                 render_to_file: false,
                                 old_unclassified: true)
            expect(actual).to eq(expected)
          end
        end

        context "when there's more than one new response" do
          it 'asks the user to answer the question' do
            expected = "This request has an <strong>unknown status</strong>. " \
                       "We're waiting for someone to read recent responses " \
                       "and update the status accordingly. Perhaps " \
                       "<strong>you</strong> might like to help out by doing " \
                       "that?"
            actual = status_text(info_request,
                                 new_responses_count: 3,
                                 is_owning_user: false,
                                 render_to_file: false,
                                 old_unclassified: true)
            expect(actual).to eq(expected)
          end
        end
      end

      context 'external request' do
        it_behaves_like "when we can't ask the user to update the status" do
          let(:info_request) do
            FactoryBot.create(
              :external_request,
              awaiting_description: true
            )
          end
          let(:message) do
            status_text(info_request,
                        new_responses_count: 1,
                        is_owning_user: true,
                        render_to_file: false,
                        old_unclassified: false)
          end
          let(:plural_message) do
            status_text(info_request,
                        new_responses_count: 3,
                        is_owning_user: true,
                        render_to_file: false,
                        old_unclassified: false)
          end
        end
      end

      context 'rendering to a file' do
        it_behaves_like "when we can't ask the user to update the status" do
          let(:message) do
            status_text(info_request,
                        new_responses_count: 1,
                        is_owning_user: true,
                        render_to_file: true,
                        old_unclassified: false)
          end
          let(:plural_message) do
            status_text(info_request,
                        new_responses_count: 3,
                        is_owning_user: true,
                        render_to_file: true,
                        old_unclassified: false)
          end
        end
      end

      context 'non-owner viewing a recent request' do
        it_behaves_like "when we can't ask the user to update the status" do
          let(:message) do
            status_text(info_request,
                        new_responses_count: 1,
                        is_owning_user: false,
                        render_to_file: false,
                        old_unclassified: false)
          end
          let(:plural_message) do
            status_text(info_request,
                        new_responses_count: 3,
                        is_owning_user: false,
                        render_to_file: false,
                        old_unclassified: false)
          end
        end
      end
    end
  end

  describe '#all_successful_requests?' do
    subject { all_successful_requests?(requests) }

    def request_for(state)
      FactoryBot.build(:info_request, described_state: state)
    end

    context 'when every request was successful' do
      let(:requests) do
        [request_for('successful'), request_for('partially_successful')]
      end

      it { is_expected.to eq(true) }
    end

    context 'when a request was not successful' do
      let(:requests) { [request_for('successful'), request_for('rejected')] }
      it { is_expected.to eq(false) }
    end

    context 'when there are no requests' do
      let(:requests) { [] }
      it { is_expected.to eq(false) }
    end
  end

  describe '#js_correspondence_navigation' do
    subject { js_correspondence_navigation }

    it { is_expected.to eq(<<~HTML.squish) }
    <div class="js-request-navigation request-navigation"
      data-next-text="Next message"
      data-prev-text="Previous message"
      data-status-text="Message [[x]] of [[y]]"></div>
    HTML
  end

  describe '#attachment_link' do
    let(:incoming_message) { FactoryBot.create(:incoming_message) }

    context 'if an icon exists for the filetype' do
      let(:jpeg_attachment) { FactoryBot.create(:jpeg_attachment,
                              incoming_message: incoming_message,
                              url_part_number: 1)
                           }

      it 'returns a link with a specific icon' do
        expect(attachment_link(jpeg_attachment.incoming_message,
                               jpeg_attachment)).
          to match('images/content_type/icon_image_jpeg_large.png')
      end
    end

    context 'if no icon exists for the filetype' do
      let(:unknown_attachment) { FactoryBot.create(:unknown_attachment,
                                  incoming_message: incoming_message,
                                  url_part_number: 1)
                              }

      it 'returns a link with the "unknown" icon' do
        expect(attachment_link(unknown_attachment.incoming_message,
                               unknown_attachment)).
          to match('images/content_type/icon_unknown.png')
      end
    end
  end

  describe '#attachment_path' do
    let(:incoming_message) { FactoryBot.create(:incoming_message) }
    let(:jpeg_attachment) do
      FactoryBot.create(:jpeg_attachment, incoming_message: incoming_message,
                                          url_part_number: 1)
    end

    context 'when given no format options' do
      it 'returns the path to the attachment with a cookie cookie_passthrough param' do
        expect(attachment_path(jpeg_attachment)).to eq(
          "/request/#{incoming_message.info_request.url_title}" \
          "/response/#{incoming_message.id}/" \
          "attach/#{jpeg_attachment.url_part_number}" \
          "/interesting.jpg?cookie_passthrough=1"
        )
      end
    end

    context 'when given an html format option' do
      it 'returns the path to the HTML version of the attachment' do
        expect(attachment_path(jpeg_attachment, html: true)).to eq(
          "/request/#{incoming_message.info_request.url_title}" \
          "/response/#{incoming_message.id}" \
          "/attach/html/#{jpeg_attachment.url_part_number}" \
          "/interesting.jpg.html"
        )
      end
    end

    context 'when project is not nil' do
      before { instance_variable_set(:@project, double(id: 1)) }

      it 'returns the URL with project_id param' do
        url = attachment_path(jpeg_attachment)
        expect(URI(url).query).to include('project_id=1')
        url = attachment_path(jpeg_attachment, html: true)
        expect(URI(url).query).to include('project_id=1')
      end
    end
  end

  describe '#attachment_url' do
    let(:incoming_message) { FactoryBot.create(:incoming_message) }
    let(:jpeg_attachment) do
      FactoryBot.create(:jpeg_attachment, incoming_message: incoming_message,
                                          url_part_number: 1)
    end

    context 'when given no format options' do
      it 'returns the URL to the attachment with a cookie cookie_passthrough param' do
        expect(attachment_url(jpeg_attachment)).to eq(
          "http://test.host" \
          "/request/#{incoming_message.info_request.url_title}" \
          "/response/#{incoming_message.id}" \
          "/attach/#{jpeg_attachment.url_part_number}" \
          "/interesting.jpg?cookie_passthrough=1"
        )
      end
    end

    context 'when cookie_passthrough is false' do
      it 'returns the URL without a cookie_passthrough param' do
        expect(attachment_url(jpeg_attachment, cookie_passthrough: false)).to eq(
          "http://test.host" \
          "/request/#{incoming_message.info_request.url_title}" \
          "/response/#{incoming_message.id}" \
          "/attach/#{jpeg_attachment.url_part_number}" \
          "/interesting.jpg"
        )
      end
    end

    context 'when given an html format option' do
      it 'returns the URL to the HTML version of the attachment' do
        expect(attachment_url(jpeg_attachment, html: true)).to eq(
          "http://test.host" \
          "/request/#{incoming_message.info_request.url_title}" \
          "/response/#{incoming_message.id}" \
          "/attach/html/#{jpeg_attachment.url_part_number}" \
          "/interesting.jpg.html"
        )
      end
    end

    context 'when project is not nil' do
      before { instance_variable_set(:@project, double(id: 1)) }

      it 'returns the URL with project_id param' do
        url = attachment_url(jpeg_attachment)
        expect(URI(url).query).to include('project_id=1')
        url = attachment_url(jpeg_attachment, html: true)
        expect(URI(url).query).to include('project_id=1')
      end
    end
  end
end
