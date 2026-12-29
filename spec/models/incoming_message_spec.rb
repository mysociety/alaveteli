# == Schema Information
#
# Table name: incoming_messages
#
#  id                             :integer          not null, primary key
#  info_request_id                :integer          not null
#  created_at                     :datetime         not null
#  updated_at                     :datetime         not null
#  raw_email_id                   :integer          not null
#  cached_attachment_text_clipped :text
#  cached_main_body_text_folded   :text
#  cached_main_body_text_unfolded :text
#  subject                        :text
#  from_email_domain              :text
#  valid_to_reply_to              :boolean
#  last_parsed                    :datetime
#  from_name                      :text
#  sent_at                        :datetime
#  prominence                     :string           default("normal"), not null
#  prominence_reason              :text
#  from_email                     :text
#  erased_at                      :datetime
#

require 'spec_helper'
require 'models/concerns/message_prominence'
require 'models/concerns/taggable'

def populate_raw_email(fixture)
  mail = get_fixture_mail(fixture, to: to, from: from)
  raw_email.update!(data: mail)
end

RSpec.describe IncomingMessage do
  it_behaves_like 'concerns/message_prominence', :incoming_message
  it_behaves_like 'concerns/taggable', :incoming_message

  describe '#json_for_api' do
    subject(:json) { message.json_for_api }

    let(:message) { FactoryBot.create(:incoming_message, :with_pdf_attachment) }
    let(:attachment) { message.get_attachments_for_display.first }

    it 'includes the message as shown on the request page' do
      expect(json).to include(
        id: message.id,
        sent_at: message.sent_at,
        from_name: message.safe_from_name,
        body: message.get_body_for_quoting
      )
      expect(json[:body]).to be_present
    end

    it 'links to the message on the request page' do
      expect(json[:url]).to eq(
        "http://#{AlaveteliConfiguration.domain}/request/" \
        "#{message.info_request.url_title}#incoming-#{message.id}"
      )
    end

    it 'includes the attachments but not the main body part' do
      expect(json[:attachments]).to eq([attachment.json_for_api])
    end

    it 'includes quoted sections' do
      message = FactoryBot.create(:plain_incoming_message)
      message.update_columns(
        cached_main_body_text_folded: 'FOLDED_QUOTED_SECTION',
        cached_main_body_text_unfolded: "Original Message\n\nThe answer is 42\n"
      )
      expect(message.json_for_api[:body]).
        to eq("Original Message\n\nThe answer is 42")
    end

    it 'includes the body of a message nobody has viewed yet' do
      message = FactoryBot.create(:plain_incoming_message)
      message.update_columns(last_parsed: nil)
      message = described_class.find(message.id)
      expect(message.json_for_api[:body]).to be_present
    end

    it 'applies censor rules' do
      message = FactoryBot.create(:plain_incoming_message)
      message.info_request.censor_rules.create!(
        text: 'Bob', replacement: '[REDACTED]',
        last_edit_editor: 'test', last_edit_comment: 'test'
      )
      expect(message.json_for_api[:from_name]).to eq('[REDACTED] Responder')
    end

    it 'omits attachments that are not public' do
      attachment.update!(prominence: 'hidden', prominence_reason: 'private')
      expect(message.reload.json_for_api[:attachments]).to be_empty
    end

    it 'omits the body when the main body part is not public' do
      message.get_main_body_text_part.
        update!(prominence: 'hidden', prominence_reason: 'private')
      expect(message.reload.json_for_api[:body]).to be_empty
    end
  end

  describe '.is_searchable' do
    subject { described_class.is_searchable }

    let!(:searchable_message) { FactoryBot.create(:incoming_message) }
    let!(:unsearchable_message) do
      FactoryBot.create(:incoming_message, :hidden)
    end

    it { is_expected.to include(searchable_message) }
    it { is_expected.not_to include(unsearchable_message) }
  end

  describe '.unparsed' do
    subject { described_class.unparsed }
    before { IncomingMessage.destroy_all }

    it 'does not include parsed messages' do
      FactoryBot.create(:incoming_message)
      unparsed = FactoryBot.create(:incoming_message, :unparsed)
      expect(subject).to match_array [unparsed]
    end
  end

  describe '.pro' do
    subject { described_class.pro }
    before { IncomingMessage.destroy_all }

    it 'finds messages belonging to pro users' do
      FactoryBot.create(:incoming_message)
      pro_user = FactoryBot.create(:pro_user)
      embargoed_request = FactoryBot.create(:embargoed_request, user: pro_user)
      pro_message = embargoed_request.incoming_messages.first
      expect(subject).to match_array [pro_message]
    end
  end

  describe 'validations' do
    subject(:incoming_message) { FactoryBot.build(:incoming_message) }

    it { is_expected.to be_valid }

    it 'requires info_request' do
      incoming_message.info_request = nil
      expect(incoming_message).not_to be_valid
    end

    it 'requires raw_email' do
      incoming_message.raw_email = nil
      expect(incoming_message).not_to be_valid
    end
  end

  describe '#response_event' do
    subject { message.response_event }

    let(:message) { FactoryBot.build(:incoming_message) }

    %i[comment_event response_event].each do |event_type|
      let!(event_type) do
        FactoryBot.create(event_type, incoming_message: message)
      end
    end

    it { is_expected.to eq(response_event) }
  end

  describe '#update_and_log_event' do
    let(:incoming_message) { FactoryBot.create(:incoming_message) }
    let(:info_request) { incoming_message.info_request }

    def last_event
      info_request.info_request_events.last
    end

    it 'logs prominence and reason changes' do
      incoming_message.update_and_log_event(
        prominence: 'hidden', prominence_reason: 'just because'
      )
      expect(last_event.event_type).to eq('edit_incoming')
      expect(last_event.params).to include(
        old_prominence: 'normal',
        prominence: 'hidden',
        old_prominence_reason: nil,
        prominence_reason: 'just because'
      )
    end

    it 'logs the saved tag string' do
      incoming_message.update_and_log_event(tag_string: 'foo  bar')
      expect(last_event.params).
        to include(old_tag_string: '', tag_string: 'foo bar')
    end

    it 'logs additional event data' do
      incoming_message.update_and_log_event(
        prominence: 'hidden', event: { editor: 'me' }
      )
      expect(last_event.params[:editor]).to eq('me')
    end

    it 'returns false and does not log an event if update fails' do
      expect do
        expect(incoming_message.update_and_log_event(prominence: nil)).
          to eq(false)
      end.to_not change { last_event }
    end
  end

  describe '#update_and_log_event!' do
    let(:incoming_message) { FactoryBot.create(:incoming_message) }
    let(:info_request) { incoming_message.info_request }

    def last_event
      info_request.info_request_events.last
    end

    it 'updates and logs an edit_incoming event' do
      incoming_message.update_and_log_event!(prominence_reason: 'just because')
      expect(incoming_message.reload.prominence_reason).to eq('just because')
      expect(last_event.event_type).to eq('edit_incoming')
    end

    it 'raises an exception if update fails' do
      expect do
        incoming_message.update_and_log_event!(prominence: nil)
      end.to raise_error(ActiveRecord::RecordInvalid)
    end

    it 'does not log an event if update fails' do
      expect do
        incoming_message.update_and_log_event!(prominence: nil)
      rescue ActiveRecord::RecordInvalid
        # expected
      end.to_not change { last_event }
    end

    it 'rolls back the update if logging fails' do
      allow(incoming_message).to receive(:log_event).
        and_raise(ActiveRecord::RecordInvalid)

      expect do
        incoming_message.update_and_log_event!(prominence: 'hidden')
      rescue ActiveRecord::RecordInvalid
        # expected
      end.to_not change { incoming_message.reload.prominence }
    end
  end

  describe '#parse_raw_email!' do
    subject { message.parse_raw_email! }

    let(:message) { FactoryBot.build(:incoming_message) }

    context 'when the raw_email is erased' do
      before do
        allow(message.raw_email).to receive(:erased?).and_return(true)
      end

      it 'raises an error' do
        expect { subject }.to raise_error(RawEmail::ErasedError)
      end
    end

    context 'when another process parses the message concurrently' do
      # Threads need their own connections and to see committed data
      self.use_transactional_tests = false

      let(:message) do
        FactoryBot.create(:incoming_message, :with_html_attachment)
      end

      before do
        # Remove the existing attachments so both parse_raw_email calls insert
        # them from scratch
        message.foi_attachments.delete_all
      end

      after do
        # Without a wrapping transaction the committed records leak into other
        # examples unless destroyed
        [message.info_request, message.info_request.user,
         message.info_request.public_body].each(&:destroy)
      end

      it 'does not store duplicate attachments' do
        concurrent_parse = nil

        # Start a second parse after this one has checked for existing
        # attachments but before it saves the rebuilt ones
        allow(message).to receive(:extract_attachments).
          and_wrap_original do |original_method|
            result = original_method.call
            concurrent_parse = Thread.new do
              ActiveRecord::Base.connection_pool.with_connection do
                IncomingMessage.find(message.id).parse_raw_email!
              end
            end
            sleep 0.5
            result
          end

        message.parse_raw_email!
        concurrent_parse.join

        expect(message.foi_attachments.reload.count).to eq(2)
      end
    end

    context 'with an existing attachment' do
      let(:message) { FactoryBot.create(:incoming_message) }
      let(:attachment) { message.foi_attachments.first }
      let(:editor) { FactoryBot.create(:admin_user) }
      let(:stored_file) { FoiAttachment.find(attachment.id).file.download }

      before do
        FactoryBot.create(
          :censor_rule,
          censorable: message.info_request,
          text: 'hereisthetext'
        )
        attachment.mask
      end

      it 'keeps the masked file of an unlocked attachment' do
        subject
        expect(stored_file).to eq('[REDACTED]')
      end

      it 'keeps the masked file of a locked attachment' do
        attachment.lock!(editor: editor, reason: 'test')
        subject
        expect(stored_file).to eq('[REDACTED]')
      end

      it 'keeps the file of a replaced attachment' do
        attachment.replace!(
          editor: editor, reason: 'test', replacement_body: 'REPLACED'
        )
        subject
        expect(stored_file).to eq('REPLACED')
      end
    end
  end

  describe '#extract_attachments!' do
    subject { message.extract_attachments! }

    let(:message) { FactoryBot.build(:incoming_message) }

    context 'when the raw_email is erased' do
      before do
        allow(message.raw_email).to receive(:erased?).and_return(true)
      end

      it 'raises an error' do
        expect { subject }.to raise_error(RawEmail::ErasedError)
      end
    end
  end

  describe '#lock_all_attachments' do
    subject { message.lock_all_attachments(editor: editor, reason: reason) }

    let!(:message) { FactoryBot.create(:incoming_message) }

    let(:editor) { FactoryBot.create(:admin_user) }
    let(:reason) { 'lock_all' }

    let!(:attachment_1) do
      FactoryBot.create(:pdf_attachment, :unlocked, incoming_message: message)
    end

    let!(:attachment_2) do
      FactoryBot.create(:csv_attachment, :unlocked, incoming_message: message)
    end

    it 'locks all attachments' do
      subject
      expect([attachment_1, attachment_2].map(&:reload)).to all(be_locked)
    end

    it { is_expected.to eq(true) }

    context 'when some attachments cannot be locked' do
      before do
        # Only stub attachment_2 to fail
        allow_any_instance_of(FoiAttachment).
          to receive(:lock!).and_wrap_original do |method, **args|
            if method.receiver.id == attachment_2.id
              raise ActiveRecord::RecordInvalid
            else
              method.call(**args)
            end
          end
      end

      it 'does not lock any of the attachments' do
        subject
        expect([attachment_1, attachment_2].map(&:reload)).to all(be_unlocked)
      end

      it 'does not expire any of the attachments' do
        expect_any_instance_of(FoiAttachment).not_to receive(:expire)
        subject
      end

      it { is_expected.to eq(false) }
    end

    context 'when logging the event' do
      subject do
        message.lock_all_attachments(
          editor: editor,
          reason: reason,
          extra: 'context'
        )
      end

      def last_event_for(attachment)
        attachment.
          info_request.
          info_request_events.
          where(event_type: 'edit_attachment').
          last
      end

      it 'logs the required editor parameter for all attachments' do
        subject
        expect(last_event_for(attachment_1).params[:editor]).to eq(editor)
        expect(last_event_for(attachment_2).params[:editor]).to eq(editor)
      end

      it 'logs the required reason parameter for all attachments' do
        subject
        expect(last_event_for(attachment_1).params[:reason]).to eq(reason)
        expect(last_event_for(attachment_2).params[:reason]).to eq(reason)
      end

      it 'logs the optional additional parameters for all attachments' do
        subject
        expect(last_event_for(attachment_1).params[:extra]).to eq('context')
        expect(last_event_for(attachment_2).params[:extra]).to eq('context')
      end
    end
  end

  describe '#all_attachments_masked_or_erased?' do
    subject { message.all_attachments_masked_or_erased? }

    let(:message) do
      FactoryBot.create(:incoming_message, :with_pdf_attachment)
    end

    let(:foi_attachments) { message.foi_attachments }

    context 'when there are no attachments' do
      before { foi_attachments.destroy_all }
      it { is_expected.to eq(true) }
    end

    context 'when all attachments are masked' do
      before do
        foi_attachments.update_all(masked_at: Time.zone.now, erased_at: nil)
      end

      it { is_expected.to eq(true) }
    end

    context 'when all attachments are erased' do
      before do
        foi_attachments.update_all(masked_at: nil, erased_at: Time.zone.now)
      end

      it { is_expected.to eq(true) }
    end

    context 'when attachments are a mix of masked and erased' do
      before do
        foi_attachments[0].update!(masked_at: Time.zone.now, erased_at: nil)
        foi_attachments[1].update!(masked_at: nil, erased_at: Time.zone.now)
      end

      it { is_expected.to eq(true) }
    end

    context 'when some attachments are neither masked nor erased' do
      before do
        foi_attachments[0].update!(masked_at: nil, erased_at: nil)
      end

      it { is_expected.to eq(false) }
    end
  end

  describe '#raw_email_erased?' do
    subject { message.raw_email_erased? }

    let(:message) { FactoryBot.build(:incoming_message) }

    before do
      allow(message).to receive(:raw_email).and_return(raw_email)
    end

    context 'when the raw_email is erased' do
      let(:raw_email) { double(erased?: true) }
      it { is_expected.to eq(true) }
    end

    context 'when the raw_email is not erased' do
      let(:raw_email) { double(erased?: false) }
      it { is_expected.to eq(false) }
    end
  end

  describe '#raw_email_erased?' do
    subject { message.raw_email_erased? }

    let(:message) { FactoryBot.build(:incoming_message) }

    before do
      allow(message).to receive(:raw_email).and_return(raw_email)
    end

    context 'when the raw_email is erased' do
      let(:raw_email) { double(erased?: true) }
      it { is_expected.to eq(true) }
    end

    context 'when the raw_email is erased' do
      let(:raw_email) { double(erased?: false) }
      it { is_expected.to eq(false) }
    end
  end

  describe '#raw_email_ensure_not_erased!' do
    let(:message) { FactoryBot.build(:incoming_message) }

    before do
      allow(message).to receive(:raw_email).and_return(raw_email)
    end

    context 'when the raw_email is erased' do
      let(:raw_email) { double(ensure_not_erased!: true) }

      it 'returns true' do
        expect(message.raw_email_ensure_not_erased!).to eq(true)
      end
    end

    context 'when the raw_email is erased' do
      let(:raw_email) do
        double.tap do |d|
          allow(d).to receive(:ensure_not_erased!).and_raise(
            RawEmail::ErasedError, 'email has been erased (ID=123)'
          )
        end
      end

      it 'raises RawEmail::ErasedError' do
        expect { message.raw_email_ensure_not_erased! }.to raise_error(
          RawEmail::ErasedError, 'email has been erased (ID=123)'
        )
      end
    end
  end

  describe '#redeliverable?' do
    subject { message.redeliverable? }

    let(:message) { FactoryBot.build(:incoming_message) }

    before do
      allow(message).to receive(:raw_email).and_return(raw_email)
    end

    context 'when the raw_email is erased' do
      let(:raw_email) { double(erased?: true) }
      it { is_expected.to eq(false) }
    end

    context 'when the raw_email is not erased' do
      let(:raw_email) { double(erased?: false) }
      it { is_expected.to eq(true) }
    end
  end

  describe '#from_name' do
    it 'returns the name in the From: field of an email' do
      inbound_email = <<-EOF.strip_heredoc
      From: FOI Person <authority@example.com>
      To: Jane Doe <request-magic-email@example.net>
      Subject: A response
      Hello, World
      EOF

      message = FactoryBot.create(:incoming_message)
      message.raw_email.data = inbound_email
      message.parse_raw_email!
      expect(message.from_name).to eq('FOI Person')
    end

    it 'returns nil if there is no name in the From: field of an email' do
      inbound_email = <<-EOF.strip_heredoc
      From: authority@example.com
      To: Jane Doe <request-magic-email@example.net>
      Subject: A response
      Hello, World
      EOF

      message = FactoryBot.create(:incoming_message)
      message.raw_email.data = inbound_email
      message.parse_raw_email!
      expect(message.from_name).to be_nil
    end

    it 'unquotes RFC 2047 headers' do
      inbound_email = <<-EOF.strip_heredoc
      From: =?iso-8859-1?Q?Coordena=E7=E3o_de_Relacionamento=2C_Pesquisa_e_Informa=E7?=
      	=?iso-8859-1?Q?=E3o/CEDI?= <geraldinequango@localhost>
      To: Jane Doe <request-magic-email@example.net>
      Subject: A response
      Hello, World
      EOF

      message = FactoryBot.create(:incoming_message)
      message.raw_email.data = inbound_email
      message.parse_raw_email!
      expect(message.from_name).
        to eq('Coordenação de Relacionamento, Pesquisa e Informação/CEDI')
    end
  end

  describe '#safe_from_name' do
    it 'applies the info request censor rules to from_name' do
      inbound_email = <<-EOF.strip_heredoc
      From: FOI Person <authority@example.com>
      To: Jane Doe <request-magic-email@example.net>
      Subject: A response
      Hello, World
      EOF

      message = FactoryBot.create(:incoming_message)
      message.raw_email.data = inbound_email
      message.parse_raw_email!
      message.reload
      FactoryBot.create(:censor_rule,
                        text: 'Person',
                        censorable: message.info_request)

      expect(message.safe_from_name).to eq('FOI [REDACTED]')
    end
  end

  describe '#safe_subject' do
    let(:message) { FactoryBot.build(:incoming_message) }

    it 'returns nil if there is no subject' do
      message.subject = nil
      expect(message.safe_subject).to be_nil
    end

    it 'masks email addresses and mobile numbers' do
      message.subject = 'Re: foo@example.com Mob: 07700 900123'
      expect(message.safe_subject).
        to eq('Re: [email address] [mobile number]')
    end

    it 'applies the info request censor rules' do
      FactoryBot.create(:censor_rule,
                        text: 'secret',
                        censorable: message.info_request)
      message.subject = 'Re: secret stuff'
      expect(message.safe_subject).to eq('Re: [REDACTED] stuff')
    end
  end

  describe '#from_email' do
    it 'returns the email address in the From header' do
      inbound_email = <<-EOF.strip_heredoc
      From: FOI Person <authority@mail.example.com>
      To: Jane Doe <request-magic-email@example.net>
      Subject: A response
      Hello, World
      EOF

      message = FactoryBot.create(:incoming_message)
      message.raw_email.data = inbound_email
      message.parse_raw_email!
      expect(message.from_email).to eq('authority@mail.example.com')
    end

    it 'returns an empty string if there is no From header' do
      inbound_email = <<-EOF.strip_heredoc
      To: Jane Doe <request-magic-email@example.net>
      Subject: A response
      Hello, World
      EOF

      message = FactoryBot.create(:incoming_message)
      message.raw_email.data = inbound_email
      message.parse_raw_email!
      expect(message.from_email).to eq('')
    end
  end

  describe '#from_email_domain' do
    it 'returns the domain part of the email address in the From header' do
      inbound_email = <<-EOF.strip_heredoc
      From: FOI Person <authority@mail.example.com>
      To: Jane Doe <request-magic-email@example.net>
      Subject: A response
      Hello, World
      EOF

      message = FactoryBot.create(:incoming_message)
      message.raw_email.data = inbound_email
      message.parse_raw_email!
      expect(message.from_email_domain).to eq('mail.example.com')
    end

    it 'returns an empty string if there is no From header' do
      inbound_email = <<-EOF.strip_heredoc
      To: Jane Doe <request-magic-email@example.net>
      Subject: A response
      Hello, World
      EOF

      message = FactoryBot.create(:incoming_message)
      message.raw_email.data = inbound_email
      message.parse_raw_email!
      expect(message.from_email_domain).to eq('')
    end
  end

  describe '#subject' do
    it 'returns the Subject: field of an email' do
      inbound_email = <<-EOF.strip_heredoc
      From: FOI Person <authority@example.com>
      To: Jane Doe <request-magic-email@example.net>
      Subject: A response
      Hello, World
      EOF

      message = FactoryBot.create(:incoming_message)
      message.raw_email.data = inbound_email
      message.parse_raw_email!
      expect(message.subject).to eq('A response')
    end

    it 'returns nil if there is no Subject: field' do
      inbound_email = <<-EOF.strip_heredoc
      From: FOI Person <authority@example.com>
      To: Jane Doe <request-magic-email@example.net>
      Hello, World
      EOF

      message = FactoryBot.create(:incoming_message)
      message.raw_email.data = inbound_email
      message.parse_raw_email!
      expect(message.subject).to be_nil
    end

    it 'unquotes RFC 2047 headers' do
      inbound_email = <<-EOF.strip_heredoc
      From: FOI Person <authority@example.com>
      To: Jane Doe <request-magic-email@example.net>
      Subject: =?iso-8859-1?Q?C=E2mara_Responde=3A__Banco_de_ideias?=
      Hello, World
      EOF

      message = FactoryBot.create(:incoming_message)
      message.raw_email.data = inbound_email
      message.parse_raw_email!
      expect(message.subject).to eq('Câmara Responde:  Banco de ideias')
    end
  end

  describe '#sent_at' do
    it 'uses the Date header if the mail has one' do
      inbound_email = <<-EOF.strip_heredoc
      From: FOI Person <authority@example.com>
      To: Jane Doe <request-magic-email@example.net>
      Subject: A response
      Date: Fri, 9 Dec 2011 10:42:02 -0200
      Hello, World
      EOF

      message = FactoryBot.create(:incoming_message)
      message.raw_email.data = inbound_email
      message.parse_raw_email!
      expect(message.sent_at).
        to eq(DateTime.parse('Fri, 9 Dec 2011 10:42:02 -0200').in_time_zone)
    end

    it 'uses the created_at attribute if there is no Date header' do
      inbound_email = <<-EOF.strip_heredoc
      From: FOI Person <authority@example.com>
      To: Jane Doe <request-magic-email@example.net>
      Subject: A response
      Hello, World
      EOF

      message = FactoryBot.create(:incoming_message)
      message.raw_email.data = inbound_email
      message.parse_raw_email!
      expect(message.sent_at).to eq(message.created_at)
    end
  end

  describe '#specific_from_name?' do
    subject { incoming_message.specific_from_name? }

    let(:body) { FactoryBot.build(:public_body, name: 'Foo') }
    let(:request) { FactoryBot.build(:info_request, public_body: body) }

    context 'when from_name is nil' do
      let(:incoming_message) do
        FactoryBot.build(:incoming_message, from_name: nil)
      end

      it { is_expected.to eq(false) }
    end

    context 'when safe_from_name is the same as the body name' do
      let(:incoming_message) do
        FactoryBot.
          build(:incoming_message, info_request: request, from_name: 'Foo')
      end

      it { is_expected.to eq(false) }
    end

    context 'when safe_from_name differs from the body name' do
      let(:incoming_message) do
        FactoryBot.
          build(:incoming_message, info_request: request, from_name: 'Bar')
      end

      it { is_expected.to eq(true) }
    end

    context 'a censor rule masks from_name' do
      let(:incoming_message) do
        FactoryBot.create(:global_censor_rule, text: 'Bar')
        FactoryBot.build(:incoming_message, from_name: 'Bar')
      end

      it { is_expected.to eq(true) }
    end
  end

  describe '#apply_masks' do
    before(:each) do
      @im = incoming_messages(:useless_incoming_message)

      @default_opts = { last_edit_editor: 'unknown',
                        last_edit_comment: 'none' }
    end

    it 'replaces text with global censor rules' do
      data = 'There was a mouse called Stilton, he wished that he was blue'
      expected = 'There was a mouse called Stilton, he said that he was blue'

      opts = { text: 'wished',
               replacement: 'said' }.merge(@default_opts)
      CensorRule.create!(opts)

      result = @im.apply_masks(data, 'text/plain', redacted_attribute: :body)

      expect(result).to eq(expected)
    end

    it 'replaces text with censor rules belonging to the info request' do
      data = 'There was a mouse called Stilton.'
      expected = 'There was a cat called Jarlsberg.'

      rules = [
        { text: 'Stilton', replacement: 'Jarlsberg' },
        { text: 'm[a-z][a-z][a-z]e', regexp: true, replacement: 'cat' }
      ]

      rules.each do |rule|
        @im.info_request.censor_rules << CensorRule.new(rule.merge(@default_opts))
      end

      result = @im.apply_masks(data, 'text/plain', redacted_attribute: :body)
      expect(result).to eq(expected)
    end

    it 'replaces text with censor rules belonging to the user' do
      data = 'There was a mouse called Stilton.'
      expected = 'There was a cat called Jarlsberg.'

      rules = [
        { text: 'Stilton', replacement: 'Jarlsberg' },
        { text: 'm[a-z][a-z][a-z]e', regexp: true, replacement: 'cat' }
      ]

      rules.each do |rule|
        @im.info_request.user.censor_rules << CensorRule.new(rule.merge(@default_opts))
      end

      result = @im.apply_masks(data, 'text/plain', redacted_attribute: :body)
      expect(result).to eq(expected)
    end

    it 'replaces text with masks belonging to the info request' do
      data = "He emailed #{ @im.info_request.incoming_email }"
      expected = "He emailed [FOI ##{ @im.info_request.id } email]"
      result = @im.apply_masks(data, 'text/plain', redacted_attribute: :body)
      expect(result).to eq(expected)
    end

    it 'replaces text with global masks' do
      data = 'His email address was stilton@example.org'
      expected = 'His email address was [email address]'
      result = @im.apply_masks(data, 'text/plain', redacted_attribute: :body)
      expect(result).to eq(expected)
    end

    it 'replaces text in binary files' do
      data = 'His email address was stilton@example.org'
      expected = 'His email address was xxxxxxx@xxxxxxx.xxx'
      result = @im.apply_masks(data, 'application/vnd.ms-word',
                               redacted_attribute: :body)
      expect(result).to eq(expected)
    end
  end

  describe 'search indexing', :postgresql do
    it 'indexes the main body correctly' do
      expect(
        SearchDocument.where(searchable_type: 'IncomingMessage').count
      ).to eq(0)
      incoming_message = FactoryBot.create(:plain_incoming_message)
      incoming_message.parse_raw_email!
      incoming_message.get_main_body_text_folded
      incoming_message.reindex
      expect(incoming_message.search_documents.count).to eq(1)
      expect(
        IncomingMessage.search_scope('rubbish', backend: :postgresql)
      ).to include(incoming_message)
    end

    it 'roots the documents at the request' do
      incoming_message = FactoryBot.create(:plain_incoming_message)
      incoming_message.get_main_body_text_folded
      incoming_message.reindex
      expect(incoming_message.search_documents.map(&:root)).
        to eq([incoming_message.info_request])
    end

    it 'indexes a message nobody has viewed when reindexing them all' do
      incoming_message = FactoryBot.create(:plain_incoming_message)
      expect(incoming_message.cached_main_body_text_folded).to be_nil

      IncomingMessage.reindex_all

      expect(
        IncomingMessage.search_scope('rubbish', backend: :postgresql)
      ).to include(incoming_message)
    end
  end

  describe '#prepare_for_reindex' do
    let(:incoming_message) { FactoryBot.build(:incoming_message) }

    it 'skips a message it cannot parse' do
      allow(incoming_message).to receive(:get_main_body_text_folded).
        and_raise(RuntimeError, 'has no raw_email')

      expect { incoming_message.prepare_for_reindex }.not_to raise_error
    end
  end

  describe '#get_body_for_indexing' do
    subject { incoming_message.get_body_for_indexing }

    let(:incoming_message) { FactoryBot.create(:incoming_message) }

    context 'guest can read main body part' do
      it 'returns body for text display' do
        is_expected.to eq('hereisthetext')
      end
    end

    context 'guest cannot read main body part' do
      before do
        ability = Object.new.extend(CanCan::Ability)
        ability.cannot :read, incoming_message.get_main_body_text_part
        allow(Ability).to receive(:guest).and_return(ability)
      end

      it 'returns blank string' do
        is_expected.to eq ''
      end
    end

    context 'main body part is missing' do
      before do
        allow(incoming_message.get_main_body_text_part).
          to receive(:body_as_text).and_raise(FoiAttachment::MissingError)
      end

      it 'returns blank string' do
        is_expected.to eq ''
      end
    end
  end

  describe '#get_body_for_quoting' do
    it 'does not incorrectly cache without the FOLDED_QUOTED_SECTION marker' do
      message = FactoryBot.create(:plain_incoming_message)
      message.get_body_for_quoting
      expect(message.get_main_body_text_folded).
        to include('FOLDED_QUOTED_SECTION')
    end
  end

  describe '#clear_in_database_caches!' do
    let(:info_request) { FactoryBot.create(:info_request_with_incoming) }
    let(:incoming_message) { info_request.incoming_messages.first }

    before do
      incoming_message.get_main_body_text_folded
      incoming_message.reload
    end

    it 'clears cached values' do
      expect(incoming_message.cached_main_body_text_folded).to be_present
      incoming_message.clear_in_database_caches!
      incoming_message.reload
      expect(incoming_message.cached_main_body_text_folded).to be_nil
    end
  end

  describe '#get_attachment_text_full' do
    it 'does not generate incompatible character encodings' do
      message = FactoryBot.create(:incoming_message)
      FactoryBot.create(:body_text,
                        body: 'hí',
                        incoming_message: message,
                        url_part_number: 2)
      FactoryBot.create(:pdf_attachment,
                        body: load_file_fixture('pdf-with-utf8-characters.pdf'),
                        incoming_message: message,
                        url_part_number: 3)

      expect { message.get_attachment_text_full }.
        to_not raise_error
    end

    it 'makes invalid utf-8 encoded attachment text valid when string responds to encode' do
      im = FactoryBot.create(:incoming_message, :with_text_attachment)
      allow(im.foi_attachments.last).to receive(:default_body).
        and_return("\xBF")

      expect(im.get_attachment_text_full.valid_encoding?).to be true
    end

    it 'includes public attachments after one the public cannot read' do
      message = FactoryBot.create(
        :incoming_message,
        foi_attachments_factories: [[:body_text], [:body_text]]
      )
      hidden, visible = message.get_attachments_for_display
      hidden.update!(prominence: 'hidden')
      allow(hidden).to receive(:default_body).and_return('hidden text')
      allow(visible).to receive(:default_body).and_return('public text')

      expect(message.get_attachment_text_full).to include('public text')
      expect(message.get_attachment_text_full).not_to include('hidden text')
    end

    context 'when censor rules apply' do
      let(:message) { FactoryBot.create(:incoming_message, :with_text_attachment) }
      let(:censor_rule) do
        FactoryBot.create(:censor_rule, text: 'hide_me', replacement: '[REDACTED]')
      end

      before do
        allow(message.foi_attachments.last).to receive(:default_body).
          and_return('This text contains hide_me that should be censored')
        message.info_request.censor_rules << censor_rule
      end

      it 'applies censor rules to the attachment text' do
        expect(message.get_attachment_text_full).to include('[REDACTED]')
        expect(message.get_attachment_text_full).not_to include('hide_me')
      end

      it 'does not apply censor rules to the attachment text if locked' do
        allow(message.foi_attachments.last).to receive(:locked?).and_return(true)
        expect(message.get_attachment_text_full).not_to include('[REDACTED]')
        expect(message.get_attachment_text_full).to include('hide_me')
      end

      it 'records the redaction against the extracted text', feature: :redaction_tracking do
        message.get_attachment_text_full

        recorded = censor_rule.redactions.
          pluck(:redactable_id, :redacted_attribute)

        expect(recorded).
          to include([message.foi_attachments.last.id, 'body_to_text'])
      end
    end

    context 'when an attachment cannot be masked' do
      let(:message) do
        FactoryBot.create(:incoming_message, :with_text_attachment)
      end

      it 'skips flagged attachments without reading their body' do
        allow(message.foi_attachments.last).to receive(:masking_failed?).
          and_return(true)
        expect(message.foi_attachments.last).to_not receive(:body_to_text)
        expect { message.get_attachment_text_full }.to_not raise_error
      end

      it 'rescues MaskingError raised while masking' do
        allow(message.foi_attachments.last).to receive(:body_to_text).
          and_raise(FoiAttachment::MaskingError)
        expect { message.get_attachment_text_full }.to_not raise_error
      end
    end
  end

  describe '#get_attachment_text_clipped' do
    it 'should clip to characters not bytes' do
      incoming_message = FactoryBot.build(:incoming_message)
      # This character is 2 bytes so the string should get sliced unless
      # we are handling multibyte chars correctly
      multibyte_string = "å" * 500_002
      incoming_message = FactoryBot.create(:incoming_message, :with_text_attachment)
      allow(incoming_message.foi_attachments.last).to receive(:default_body).
        and_return(multibyte_string)
      # an extra two bytes added for new lines at the end of the string
      expect(incoming_message.get_attachment_text_clipped.length).to eq(500_004)
    end

    it 'strips null bytes from the extracted clipped text' do
      message = FactoryBot.create(:incoming_message)
      FactoryBot.
        create(:body_text, body: "hi\u0000", incoming_message: message)
      message.reload
      expect(message.get_attachment_text_clipped).to eq("hi\n\n")
    end

    context 'when censor rules apply' do
      let(:message) { FactoryBot.create(:incoming_message, :with_text_attachment) }
      let(:censor_rule) do
        FactoryBot.create(:censor_rule, text: 'hide_me', replacement: '[REDACTED]')
      end

      before do
        allow(message.foi_attachments.last).to receive(:default_body).
          and_return('This text contains hide_me that should be censored')
        message.info_request.censor_rules << censor_rule
      end

      it 'applies censor rules to the attachment text' do
        expect(message.get_attachment_text_clipped).to include('[REDACTED]')
        expect(message.get_attachment_text_clipped).not_to include('hide_me')
      end

      it 'does not apply censor rules to the attachment text if locked' do
        allow(message.foi_attachments.last).to receive(:locked?).and_return(true)
        expect(message.get_attachment_text_full).not_to include('[REDACTED]')
        expect(message.get_attachment_text_full).to include('hide_me')
      end
    end
  end

  describe '#legislation' do
    let(:info_request) { FactoryBot.build(:info_request) }

    let(:message) do
      FactoryBot.build(:incoming_message, info_request: info_request)
    end

    it 'delegates to the info request' do
      legislation = double(:legislation)
      expect(info_request).to receive(:legislation).and_return(legislation)
      expect(message.legislation).to eq legislation
    end
  end

  describe '#refusals' do
    let(:message) { FactoryBot.build(:incoming_message) }
    let(:legislation) { double(:legislation) }

    before do
      allow(message).to receive(:get_main_body_text_folded).and_return('TEXT')
      allow(message).to receive(:legislation).and_return(legislation)
    end

    it 'finds references' do
      expect(legislation).to receive(:find_references).with('TEXT').
        and_return([])
      message.refusals
    end

    it 'returns references which are refusals' do
      refusal_1 = double(:refusal_1, refusal?: true).as_null_object
      refusal_2 = double(:refusal_2, refusal?: true).as_null_object
      other = double(:not_refusal, refusal?: false)

      allow(legislation).to receive(:find_references).and_return(
        [refusal_1, refusal_2, other]
      )
      expect(message.refusals).to match_array([refusal_1, refusal_2])
    end

    it 'returns unique parent references based on the parent to_s' do
      parent_1 = double(:parent_1, to_s: 'Section 1')
      parent_2 = double(:parent_2, to_s: 'Section 1')
      refusal_1 = double(:refusal_1, refusal?: true, parent: parent_1)
      refusal_2 = double(:refusal_2, refusal?: true, parent: parent_2)

      allow(legislation).to receive(:find_references).and_return(
        [refusal_1, refusal_2]
      )
      expect(message.refusals).to match_array([parent_1])
    end
  end

  describe '#refusals?' do
    subject { message.refusals? }

    let(:message) { FactoryBot.build(:incoming_message) }

    context 'if there are refusals' do
      before { allow(message).to receive(:refusals).and_return([double]) }
      it { is_expected.to eq(true) }
    end

    context 'if there are no refusals' do
      before { allow(message).to receive(:refusals).and_return([]) }
      it { is_expected.to eq(false) }
    end
  end

  describe '#locked?' do
    subject { message.locked? }

    let(:message) { FactoryBot.build(:incoming_message) }

    context 'if there are locked attachments' do
      before do
        FactoryBot.create(:body_text, incoming_message: message, locked: true)
      end

      it { is_expected.to eq(true) }
    end

    context 'if there are no locked attachments' do
      it { is_expected.to eq(false) }
    end
  end

  describe '#storage_keys' do
    let(:incoming_message) { FactoryBot.create(:incoming_message) }

    it 'returns blob keys from raw email and foi attachments' do
      storage_keys = incoming_message.storage_keys

      expect(storage_keys).to be_an(Hash)
      expect(storage_keys).to include(
        raw_email: incoming_message.raw_email.file.blob.key,
        attachments: incoming_message.foi_attachments.map { _1.file.blob.key }
      )
    end

    context 'when no attachments are present' do
      let(:incoming_message) { FactoryBot.create(:incoming_message) }

      before do
        allow(incoming_message.raw_email).to receive(:file).
          and_return(double(attached?: false))
        allow(incoming_message).to receive(:foi_attachments).and_return([])
      end

      it 'returns an hash without any keys' do
        expect(incoming_message.storage_keys).
          to eq({ raw_email: nil, attachments: [] })
      end
    end
  end
end

RSpec.describe IncomingMessage, "when the prominence is changed" do
  let(:request) { FactoryBot.create(:info_request) }

  it "updates the info_request's last_public_response_at to nil when hidden" do
    im = FactoryBot.create(:incoming_message, info_request: request)
    response_event = FactoryBot.
                      create(:info_request_event, event_type: 'response',
                                                  info_request: request,
                                                  incoming_message: im)
    im.prominence = 'hidden'
    im.save!
    expect(request.last_public_response_at).to be_nil
  end

  it "updates the info_request's last_public_response_at to a timestamp \
      when unhidden" do
    im = FactoryBot.create(:incoming_message, prominence: 'hidden',
                                              info_request: request)
    response_event = FactoryBot.
                       create(:info_request_event, event_type: 'response',
                                                   info_request: request,
                                                   incoming_message: im)
    im.prominence = 'normal'
    im.save!
    expect(request.last_public_response_at).to be_within(1.second).
      of(response_event.created_at)
  end
end

RSpec.describe 'when destroying a message' do
  let(:incoming_message) { FactoryBot.create(:plain_incoming_message) }

  it 'destroys the incoming message' do
    incoming_message.destroy
    expect(IncomingMessage.where(id: incoming_message.id)).to be_empty
  end

  it 'should destroy the related info_request_event' do
    info_request = incoming_message.info_request
    info_request.log_event(
      'response',
      incoming_message_id: incoming_message.id
    )
    incoming_message.reload
    incoming_message.destroy
    expect(InfoRequestEvent.where(incoming_message_id: incoming_message.id)).
      to be_empty
  end

  it 'should nullify outgoing_message_followups' do
    outgoing_message = FactoryBot.
                         create(:initial_request,
                                info_request: incoming_message.info_request,
                                incoming_message_followup_id: incoming_message.id)
    incoming_message.reload
    incoming_message.destroy

    expect(OutgoingMessage.
      where(incoming_message_followup_id: incoming_message.id)).to be_empty
    expect(OutgoingMessage.where(id: outgoing_message.id)).
      to eq([outgoing_message])
  end

  it 'destroys the associated raw email' do
    raw_email = incoming_message.raw_email
    incoming_message.destroy
    expect(RawEmail.where(id: raw_email.id)).to be_empty
  end

  context 'with attachments' do
    let(:incoming_with_attachment) {
      FactoryBot.create(:incoming_message, :with_html_attachment)
    }

    it 'destroys the incoming message' do
      incoming_with_attachment.destroy
      expect(IncomingMessage.where(id: incoming_with_attachment.id)).
        to be_empty
    end

    it 'should destroy associated attachments' do
      incoming_with_attachment.destroy
      expect(
        FoiAttachment.where(incoming_message_id: incoming_with_attachment.id)
      ).to be_empty
    end
  end
end

RSpec.describe 'when erasing a message' do
  let(:admin) { FactoryBot.create(:admin_user, name: 'Alice') }

  let(:raw_email) { FactoryBot.create(:raw_email) }

  let(:message) do
    FactoryBot.create(:incoming_message, raw_email: raw_email)
  end

  let(:to) { message.info_request.incoming_email }
  let(:from) { message.info_request.public_body.request_email }

  it 'keeps the message with nullified fields' do
    message.erase!(editor: admin, reason: 'GDPR')
    message.reload

    expect(message.from_name).to be_nil
    expect(message.from_email).to be_nil
    expect(message.from_email_domain).to be_nil
    expect(message.subject).to be_nil
    expect(message.cached_main_body_text_folded).to be_nil
    expect(message.cached_main_body_text_unfolded).to be_nil
    expect(message.cached_attachment_text_clipped).to be_nil

    last_event = message.info_request.info_request_events.last
    expect(last_event.event_type).to eq('erase_incoming')
    expect(last_event.params[:incoming_message]).to eq(message)

    expect(message.search_documents).to be_empty
  end

  it 'erases all attachments and the raw email' do
    populate_raw_email('incoming-request-multiple-attachments.eml')
    message.extract_attachments!
    expect(message.foi_attachments.count).to eq(6)
    message.erase!(editor: admin, reason: 'GDPR')

    expect(message.foi_attachments.map(&:erased?)).to all(be true)
    expect(message.raw_email.erased?).to be true
  end
end

RSpec.describe IncomingMessage, " when dealing with incoming mail" do
  before(:each) do
    @im = incoming_messages(:useless_incoming_message)
  end

  after(:all) do
    ActionMailer::Base.deliveries.clear
  end

  it 'should correctly parse multipart mails with a linebreak in the boundary marker' do
    ir = info_requests(:fancy_dog_request)
    receive_incoming_mail('space-boundary.eml', to: ir.incoming_email)
    message = ir.incoming_messages[1]
    expect(message.parts.size).to eq(2)
    expect(message.multipart?).to eq(true)
  end

  it "should correctly fold various types of footer" do
    path = Rails.root.join(
      "spec", "fixtures", "files", "email-folding-example-*.txt"
    )
    Dir.glob(path).each do |file|
      message = File.read(file)
      parsed = IncomingMessage.remove_quoted_sections(message)
      expected = File.read("#{file}.expected")
      expect(parsed).to be_equal_modulo_whitespace_to expected
    end
  end

  it "should ensure cached body text has been parsed correctly" do
    ir = info_requests(:fancy_dog_request)
    receive_incoming_mail('quoted-subject-iso8859-1.eml',
                          to: ir.incoming_email)
    message = ir.incoming_messages[1]
    expect(message.get_main_body_text_unfolded).not_to include("Email has no body")
  end

  it "should correctly convert HTML even when there's a meta tag asserting that it is iso-8859-1 which would normally confuse elinks" do
    ir = info_requests(:fancy_dog_request)
    receive_incoming_mail('quoted-subject-iso8859-1.eml',
                          to: ir.incoming_email)
    message = ir.incoming_messages[1]
    message.parse_raw_email
    expect(message.get_main_body_text_part.charset).to eq("iso-8859-1")
    expect(message.get_main_body_text_internal).to include("política")
  end

  it 'should deal with GB18030 text even if the charset is missing' do
    ir = info_requests(:fancy_dog_request)
    receive_incoming_mail('no-part-charset-bad-utf8.eml',
                          to: ir.incoming_email)
    message = ir.incoming_messages[1]
    message.parse_raw_email
    expect(message.get_main_body_text_internal).to include("贵公司负责人")
  end

  it 'should not error on display of a message which has no charset set on the body part and is not good UTF-8' do
    ir = info_requests(:fancy_dog_request)
    receive_incoming_mail('no-part-charset-random-data.eml',
                          to: ir.incoming_email)
    message = ir.incoming_messages[1]
    message.parse_raw_email
    expect(message.get_main_body_text_internal).to include("The above text was badly encoded")
  end

  it 'should convert DOS-style linebreaks to Unix style' do
    ir = info_requests(:fancy_dog_request)
    receive_incoming_mail('dos-linebreaks.eml', to: ir.incoming_email)
    message = ir.incoming_messages[1]
    message.parse_raw_email
    expect(message.get_main_body_text_internal).not_to match(/\r\n/)
  end

  it "should fold multiline sections" do
    {
      "foo\n--------\nconfidential"                                       => "foo\nFOLDED_QUOTED_SECTION\n", # basic test
      "foo\n--------\nbar - confidential"                                 => "foo\nFOLDED_QUOTED_SECTION\n", # allow scorechar inside folded section
      "foo\n--------\nbar\n--------\nconfidential"                        => "foo\n--------\nbar\nFOLDED_QUOTED_SECTION\n", # don't assume that anything after a score is a folded section
      "foo\n--------\nbar\n--------\nconfidential\n--------\nrest"        => "foo\n--------\nbar\nFOLDED_QUOTED_SECTION\nrest", # don't assume that a folded section continues to the end of the message
      "foo\n--------\nbar\n- - - - - - - -\nconfidential\n--------\nrest" => "foo\n--------\nbar\nFOLDED_QUOTED_SECTION\nrest" # allow spaces in the score
    }.each do |input,output|
      expect(IncomingMessage.remove_quoted_sections(input)).to eq(output)
    end
  end

  it 'should insert some text for messages without a body' do
    ir = info_requests(:fancy_dog_request)
    receive_incoming_mail('no-body.eml', to: ir.incoming_email)
    message = ir.incoming_messages[1]
    message.parse_raw_email
    expect(message.get_main_body_text_internal).
      to eq "[ Email has no body, please see attachments ]"
  end

  it "should load an email with funny MIME settings" do
    ActionMailer::Base.deliveries.clear
    # just send it to the holding pen
    expect(InfoRequest.holding_pen_request.incoming_messages.count).to eq(0)
    receive_incoming_mail("humberside-police-odd-mime-type.eml",
                          to: 'dummy')
    expect(InfoRequest.holding_pen_request.incoming_messages.count).to eq(1)

    # clear the notification of new message in holding pen
    deliveries = ActionMailer::Base.deliveries
    expect(deliveries.size).to eq(1)
    deliveries.clear

    incoming_message = InfoRequest.holding_pen_request.incoming_messages[0]

    # This will raise an error if the bug in TMail hasn't been fixed
    incoming_message.get_body_for_html_display
  end

  it 'should handle a main body part that is just quoted content in an email that has
        no subject' do
    i = FactoryBot.build(:incoming_message)
    allow(i).to receive(:get_main_body_text_unfolded).and_return("some quoting")
    allow(i).to receive(:get_main_body_text_folded).and_return("FOLDED_QUOTED_SECTION")
    allow(i).to receive(:subject).and_return(nil)
    i.get_body_for_html_display
  end
end

RSpec.describe IncomingMessage, " display attachments" do
  it "should not show slashes in filenames" do
    incoming_message = FactoryBot.build(:incoming_message)
    foi_attachment = incoming_message.foi_attachments.build
    # http://www.whatdotheyknow.com/request/post_commercial_manager_librarie#incoming-17233
    foi_attachment.filename = "FOI/09/066 RESPONSE TO FOI REQUEST RECEIVED 21st JANUARY 2009.txt"
    expected_display_filename = foi_attachment.filename.gsub(/\//, " ")
    expect(foi_attachment.display_filename).to eq(expected_display_filename)
  end

  it "should not show slashes in subject generated filenames" do
    incoming_message = FactoryBot.build(:incoming_message)
    foi_attachment = incoming_message.foi_attachments.build
    # http://www.whatdotheyknow.com/request/post_commercial_manager_librarie#incoming-17233
    foi_attachment.within_rfc822_subject = "FOI/09/066 RESPONSE TO FOI REQUEST RECEIVED 21st JANUARY 2009"
    foi_attachment.content_type = 'text/plain'
    foi_attachment.ensure_filename!
    expected_display_filename = foi_attachment.within_rfc822_subject.gsub(/\//, " ") + ".txt"
    expect(foi_attachment.display_filename).to eq(expected_display_filename)
  end
end

RSpec.describe IncomingMessage, " folding quoted parts of emails" do
  it 'should fold an example lotus notes quoted part converted from HTML correctly' do
    ir = info_requests(:fancy_dog_request)
    receive_incoming_mail('lotus-notes-quoting.eml',
                          to: ir.incoming_email)
    message = ir.incoming_messages[1]
    expect(message.get_main_body_text_folded).to match(/FOLDED_QUOTED_SECTION/)
  end

  it 'should fold a plain text lotus notes quoted part correctly' do
    text = "FOI Team\n\n\nInfo Requester <xxx@whatdotheyknow.com>=20\nSent by: Info Requester <request-bounce-xxxxx@whatdotheyknow.com>\n06/03/08 10:00\nPlease respond to\nInfo Requester <request-xxxx@whatdotheyknow.com>"
    @incoming_message = IncomingMessage.new
    allow(@incoming_message).to receive_message_chain(:info_request, :user_name).and_return("Info Requester")
    expect(@incoming_message.remove_lotus_quoting(text)).to match(/FOLDED_QUOTED_SECTION/)
  end

  it 'should not error when trying to fold lotus notes quoted parts on a request with no user_name' do
    text = "hello"
    @incoming_message = IncomingMessage.new
    allow(@incoming_message).to receive_message_chain(:info_request, :user_name).and_return(nil)
    expect(@incoming_message.remove_lotus_quoting(text)).to eq('hello')
  end

  it "cope with [ in user names properly" do
    @incoming_message = IncomingMessage.new
    allow(@incoming_message).to receive_message_chain(:info_request, :user_name).and_return("Sir [ Bobble")
    # this gives a warning if [ is in the name
    text = @incoming_message.remove_lotus_quoting("Sir [ Bobble \nSent by: \n")
    expect(text).to eq("\n\nFOLDED_QUOTED_SECTION")
  end

  it 'should fold an example of another kind of forward quoting' do
    ir = info_requests(:fancy_dog_request)
    receive_incoming_mail('forward-quoting-example.eml',
                          to: ir.incoming_email)
    message = ir.incoming_messages[1]
    expect(message.get_main_body_text_folded).to match(/FOLDED_QUOTED_SECTION/)
  end

  it 'should fold a further example of forward quoting' do
    ir = info_requests(:fancy_dog_request)
    receive_incoming_mail('forward-quoting-example-2.eml',
                          to: ir.incoming_email)
    message = ir.incoming_messages[1]
    body_text = message.get_main_body_text_folded
    expect(body_text).to match(/FOLDED_QUOTED_SECTION/)
    # check that the quoted section incorporates both quoted messages
    expect(body_text).not_to match('Subject: RE: Freedom of Information request')
  end
end

RSpec.describe IncomingMessage, " when uudecoding bad messages" do
  let(:raw_email) { FactoryBot.create(:raw_email) }

  let(:im) do
    FactoryBot.create(:incoming_message, raw_email: raw_email)
  end

  let(:to) { im.info_request.incoming_email }
  let(:from) { im.info_request.public_body.request_email }

  it "decodes a valid uuencoded attachment" do
    populate_raw_email('simple-uuencoded-attachment.eml')
    im.extract_attachments!

    im.reload
    attachments = im.foi_attachments
    expect(attachments.size).to eq(2)
    allow(attachments[1]).to receive(:masked?).and_return(true)
    expect(attachments[1].filename).to eq('Happy.txt')
    expect(attachments[1].body).to eq("Happy today for to be one of peace and serene time.\n")
    expect(im.get_attachments_for_display.size).to eq(1)
  end

  it "should be able to do it at all" do
    populate_raw_email('incoming-request-bad-uuencoding.eml')
    im.extract_attachments!

    im.reload
    attachments = im.foi_attachments
    expect(attachments.size).to eq(2)
    expect(attachments[1].filename).to eq('moo.txt')
    expect(im.get_attachments_for_display.size).to eq(1)
  end

  it "decodes an attachment where the uudecode program reports a 'No end line' error" do
    # See https://github.com/mysociety/alaveteli/issues/2508
    populate_raw_email('incoming-request-bad-uuencoding-2.eml')
    im.extract_attachments!

    im.reload
    attachments = im.foi_attachments
    expect(attachments.size).to eq(2)
    expect(attachments[1].filename).to eq('ResponseT5741 15.doc')
    expect(attachments[1].display_size).to eq('123K')
    expect(im.get_attachments_for_display.size).to eq(1)
  end

  it "should still work when parsed from the raw email" do
    mail = get_fixture_mail('inline-uuencode.eml')
    im = incoming_messages(:useless_incoming_message)
    allow(im.raw_email).to receive(:mail!).and_return(mail)
    im.parse_raw_email!
    attachments = im.foi_attachments
    expect(attachments.size).to eq(2)
  end

  it "should apply censor rules" do
    populate_raw_email('incoming-request-bad-uuencoding.eml')
    ir = im.info_request

    @censor_rule = CensorRule.new
    @censor_rule.text = "moo"
    @censor_rule.replacement = "bah"
    @censor_rule.last_edit_editor = "unknown"
    @censor_rule.last_edit_comment = "none"
    ir.censor_rules << @censor_rule
    im.extract_attachments!

    expect(im.get_attachments_for_display.map(&:display_filename)).to eq([
      'bah.txt'
    ])
  end
end

RSpec.describe IncomingMessage, "when messages are attached to messages" do
  let(:raw_email) { FactoryBot.create(:raw_email) }

  let(:im) do
    FactoryBot.create(:incoming_message, raw_email: raw_email)
  end

  let(:to) { im.info_request.incoming_email }
  let(:from) { im.info_request.public_body.request_email }

  it 'should expand an RFC822 attachment' do
    # Note that this spec will only pass using Tmail in the timezone set as datetime headers
    # are rendered out in the local time - using the Mail gem this is not necessary
    with_env_tz('London') do
      populate_raw_email('rfc822-attachment.eml')
      im.parse_raw_email!
      attachments = im.get_attachments_for_display
      expect(attachments.size).to eq(1)
      attachment = attachments.first

      expect(attachment.content_type).to eq('text/plain')
      expect(attachment.filename).to eq("Freedom of Information request.txt")
      expect(attachment.charset).to eq("utf-8")
      expect(attachment.within_rfc822_subject).to eq("Freedom of Information request")
      expect(attachment.hexdigest).to eq('f10fe56e4f2287685a58b71329f09639')
    end
  end

  it "should flatten all the attachments out" do
    populate_raw_email('incoming-request-attach-attachments.eml')
    im.extract_attachments!

    attachments = im.get_attachments_for_display
    expect(attachments.map(&:display_filename)).to eq([
      'Same attachment twice.txt',
      'hello.txt',
      'hello.txt'
    ])
  end

  it 'should add headers to attached plain text message bodies' do
    # Note that this spec will only pass using Tmail in the timezone set as datetime headers
    # are rendered out in the local time - using the Mail gem this is not necessary
    with_env_tz('London') do
      populate_raw_email('incoming-request-attachment-headers.eml')
      im.parse_raw_email!
      attachments = im.get_attachments_for_display
      expect(attachments.size).to eq(2)
      expect(attachments[0].body).to match('Date: Fri, 23 May 2008')
    end
  end
end

RSpec.describe IncomingMessage, "when Outlook messages are attached to messages" do
  let(:raw_email) { FactoryBot.create(:raw_email) }

  let(:im) do
    FactoryBot.create(:incoming_message, raw_email: raw_email)
  end

  let(:to) { im.info_request.incoming_email }
  let(:from) { im.info_request.public_body.request_email }

  it "should flatten all the attachments out" do
    populate_raw_email('incoming-request-oft-attachments.eml')
    im.extract_attachments!

    expect(im.get_attachments_for_display.map(&:display_filename)).to eq([
      'test.html', # picks HTML rather than text by default, as likely to render better
      'attach.txt'
    ])
  end
end

RSpec.describe IncomingMessage, "when TNEF attachments are attached to messages" do
  let(:raw_email) { FactoryBot.create(:raw_email) }

  let(:im) do
    FactoryBot.create(:incoming_message, raw_email: raw_email)
  end

  let(:to) { im.info_request.incoming_email }
  let(:from) { im.info_request.public_body.request_email }

  it "should flatten all the attachments out" do
    populate_raw_email('incoming-request-tnef-attachments.eml')
    im.extract_attachments!

    expect(im.get_attachments_for_display.map(&:display_filename)).to eq([
      'FOI 09 02976i.doc',
      'FOI 09 02976iii.doc'
    ])
  end

  it 'does not attempt to save null bytes to the database' do
    populate_raw_email('incoming-request-tnef-only.eml')
    im.extract_attachments!

    expect { im.get_main_body_text_unfolded }.not_to raise_error
    expect { im.get_main_body_text_folded }.not_to raise_error
    expect { im.cached_attachment_text_clipped }.not_to raise_error
  end
end

RSpec.describe IncomingMessage, "when extracting attachments" do
  it 'handles the case where reparsing changes the body of the main part
        and the cached attachment has been deleted' do
    # original set of attachment attributes
    attachment_attributes = { url_part_number: 1,
                              within_rfc822_subject: nil,
                              content_type: "text/plain",
                              charset: nil,
                              body: "No way!\n",
                              hexdigest: "0c8b1b0f5cb9c94ed15a180e73b5c7d1",
                              filename: nil }

    # Make a small change in the body returned for the attachment
    new_attachment_attributes = attachment_attributes.merge(body: "No way!",
                                                            hexdigest: "74d2c0a41e074f9cebe49324d5b47414")

    # Simulate parsing with the original attachments
    allow(MailHandler).to receive(:get_attachment_attributes).and_return([attachment_attributes])
    incoming_message = incoming_messages(:useless_incoming_message)

    # Extract the attachments
    incoming_message.extract_attachments!

    # delete the cached file for the main body part
    main = incoming_message.get_main_body_text_part
    main.delete_cached_file!

    # Simulate reparsing with the slightly changed body
    allow(MailHandler).to receive(:get_attachment_attributes).and_return([new_attachment_attributes])

    # Re-extract the attachments
    incoming_message.extract_attachments!

    attachments = incoming_message.foi_attachments
    expect(attachments.size).to eq(1)
    expect(attachments.first.hexdigest).to eq("74d2c0a41e074f9cebe49324d5b47414")
    expect(attachments.first.body).to eq('No way!')
  end

  it 'does not raise error if existing hidden attachment will be retained' do
    incoming_message = FactoryBot.create(:incoming_message)
    foi_attachment = incoming_message.foi_attachments.first
    foi_attachment.update(prominence: 'hidden')

    expect { incoming_message.extract_attachments! }.to_not raise_error
  end

  it 'raises error if existing hidden attachment will be deleted' do
    incoming_message = FactoryBot.create(:incoming_message)
    foi_attachment = incoming_message.foi_attachments.first
    foi_attachment.update(prominence: 'hidden', hexdigest: '123')

    expect { incoming_message.extract_attachments! }.to raise_error(
      IncomingMessage::Attachments::UnableToExtractAttachments
    )
  end

  it 'raises error if existing locked attachment will be deleted' do
    incoming_message = FactoryBot.create(:incoming_message)
    foi_attachment = incoming_message.foi_attachments.first
    foi_attachment.update(locked: true, hexdigest: '123')

    expect { incoming_message.extract_attachments! }.to raise_error(
      IncomingMessage::Attachments::UnableToExtractAttachments
    )
  end
end

RSpec.describe IncomingMessage, 'when getting the body of a message for html display' do
  let(:incoming_message) { IncomingMessage.new }

  it 'should replace any masked email addresses with a link to the help page' do
    body_text = 'there was an [email address] here'
    allow(incoming_message).to receive(:get_main_body_text_folded).
      and_return(body_text)
    allow(incoming_message).to receive(:get_main_body_text_unfolded).
      and_return(body_text)

    expected = '<p>there was an [<a href="/help/officers#mobiles">email ' \
               'address</a>] here</p>'
    expect(incoming_message.get_body_for_html_display).to eq(expected)
  end

  it "interprets single line breaks as <br> tags" do
    body_text = "Hello,\nI am a test message\nWith multiple lines"
    allow(incoming_message).to receive(:get_main_body_text_folded).
      and_return(body_text)
    allow(incoming_message).to receive(:get_main_body_text_unfolded).
      and_return(body_text)

    expected = "<p>Hello,\n<br />I am a test message\n<br />With " \
               "multiple lines</p>"
    expect(incoming_message.get_body_for_html_display).to include(expected)
  end

  it "interprets double line breaks as <p> tags" do
    body_text = "Hello,\n\nI am a test message\n\nWith multiple lines"
    allow(incoming_message).to receive(:get_main_body_text_folded).
      and_return(body_text)
    allow(incoming_message).to receive(:get_main_body_text_unfolded).
      and_return(body_text)

    expected = "<p>Hello,</p>\n\n<p>I am a test message</p>\n\n<p>With " \
               "multiple lines</p>"
    expect(incoming_message.get_body_for_html_display).to include(expected)
  end

  it "removes excess linebreaks" do
    body_text = "Line 1\n\n\n\n\n\n\n\n\n\nLine 2"
    allow(incoming_message).to receive(:get_main_body_text_folded).
      and_return(body_text)
    allow(incoming_message).to receive(:get_main_body_text_unfolded).
      and_return(body_text)

    expected = "<p>Line 1</p>\n\n<p>Line 2</p>"
    expect(incoming_message.get_body_for_html_display).to include(expected)
  end

  context 'when the body contains only quoted text' do
    let(:incoming_message) { FactoryBot.build(:incoming_message) }

    before do
      allow(incoming_message).to receive(:get_main_body_text_folded).
        and_return('FOLDED_QUOTED_SECTION')
      allow(incoming_message).to receive(:get_main_body_text_unfolded).
        and_return('> quoted')
      incoming_message.subject = 'Re: foo@example.com Mob: 07700 900123 secret'
      FactoryBot.create(:censor_rule,
                        text: 'secret',
                        censorable: incoming_message.info_request)
    end

    it 'shows the subject with masks and censor rules applied' do
      html = incoming_message.get_body_for_html_display
      expect(html).to include('[Subject only] Re: [email address] ' \
                              '[mobile number] [REDACTED]')
      expect(html).not_to include('foo@example.com')
      expect(html).not_to include('07700 900123')
      expect(html).not_to include('secret')
    end

    it 'masks the subject when the main body part is locked' do
      locked_part = instance_double(FoiAttachment, locked?: true)
      allow(incoming_message).to receive(:get_main_body_text_part).
        and_return(locked_part)
      html = incoming_message.get_body_for_html_display
      expect(html).not_to include('foo@example.com')
      expect(html).not_to include('secret')
    end
  end
end

RSpec.describe IncomingMessage, 'when getting the main body text' do
  context 'when the main body text is more than 1MB' do
    before do
      @incoming_message = FactoryBot.create(:incoming_message)
      allow(@incoming_message).to receive(:get_main_body_text_internal).
        and_return("x" * 1_000_010)
    end

    it 'raises an exception' do
      expected_text = "main body text more than 1 MB, need " \
                      "to implement clipping like for attachment " \
                      "text, or there is some other MIME decoding " \
                      "problem or similar"
      expect { @incoming_message.get_main_body_text_unfolded }.
        to raise_error(RuntimeError, expected_text)
    end
  end

  context 'when censor rules apply' do
    let(:message) { FactoryBot.create(:incoming_message, :with_text_attachment) }
    let(:censor_rule) do
      FactoryBot.create(:censor_rule, text: 'hide_me', replacement: '[REDACTED]')
    end

    before do
      allow(message).to receive(:get_main_body_text_internal).
        and_return('This text contains hide_me that should be censored')
      message.info_request.censor_rules << censor_rule
    end

    it 'applies censor rules to the main body text' do
      expect(message.get_main_body_text_unfolded).to include('[REDACTED]')
      expect(message.get_main_body_text_unfolded).not_to include('hide_me')
    end

    it 'does not apply censor rules to the main body text if locked' do
      allow(message.get_main_body_text_part).to receive(:locked?).and_return(true)
      expect(message.get_main_body_text_unfolded).not_to include('[REDACTED]')
      expect(message.get_main_body_text_unfolded).to include('hide_me')
    end
  end

  context 'when main body attachment goes missing' do
    let(:incoming_message) { FactoryBot.create(:incoming_message) }

    before do
      # ensure main body part can't be found and is unmasked so #unmasked_body
      # is called
      incoming_message.get_main_body_text_part.update(
        filename: 'incorrect', hexdigest: 'incorrect', masked_at: nil
      )

      # stub method to find original attachment by its content
      allow(MailHandler).to receive(
        :attempt_to_find_original_attachment_attributes
      ).and_return(nil)
    end

    it 'rebuilds missing attachments without erroring' do
      expect { incoming_message.get_main_body_text_internal }.to change(
        incoming_message, :get_main_body_text_part
      )
    end

    it 'returns the rebuilt attachment body' do
      expect(incoming_message.get_main_body_text_internal).to eq(
        'hereisthetext'
      )
    end
  end

  context 'when main body attachment is erased' do
    let(:incoming_message) { FactoryBot.create(:incoming_message) }

    before do
      allow(incoming_message.get_main_body_text_part).to receive(:erased?).
        and_return(true)
    end

    it 'returns an empty string' do
      expect(incoming_message.get_main_body_text_internal).to eq ''
    end
  end

  context 'when main body attachment cannot be masked' do
    let(:incoming_message) { FactoryBot.create(:incoming_message) }

    before do
      allow(incoming_message.get_main_body_text_part).to receive(:body_as_text).
        and_raise(FoiAttachment::MaskingError)
    end

    it 'returns a note in place of the body text' do
      expect(incoming_message.get_main_body_text_internal).
        to include('We were not able to process this message')
    end

    it 'does not raise when detecting refusals' do
      expect { incoming_message.refusals? }.to_not raise_error
    end
  end

  context 'when main body attachment is missing' do
    let(:incoming_message) { FactoryBot.create(:incoming_message) }
    let(:main_part) { incoming_message.get_main_body_text_part }

    it 'retries once to find a rebuilt part' do
      calls = 0
      allow(main_part).to receive(:body_as_text).and_wrap_original do |m|
        calls += 1
        raise FoiAttachment::MissingError if calls == 1

        m.call
      end

      expect(incoming_message.get_main_body_text_internal).
        to include('hereisthetext')
    end

    it 'raises when the part is still missing' do
      allow(main_part).to receive(:body_as_text).
        and_raise(FoiAttachment::MissingError)

      expect { incoming_message.get_main_body_text_internal }.
        to raise_error(FoiAttachment::MissingError)
      expect(main_part).to have_received(:body_as_text).twice
    end
  end
end
