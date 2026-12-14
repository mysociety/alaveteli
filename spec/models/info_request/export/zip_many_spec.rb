require 'spec_helper'

RSpec.describe InfoRequest::Export::ZipMany do
  let(:zippable_file) { described_class::ZippableFile }

  let(:info_requests) { InfoRequest.where(id: request.id) }
  let(:ability) { Object.new.extend(CanCan::Ability) }
  let(:request) { FactoryBot.create(:info_request) }

  let(:instance) { described_class.new(info_requests, ability: ability) }

  describe 'initialisation' do
    it 'stores info_requests' do
      expect(instance.info_requests).to eq info_requests
    end

    it 'stores ability' do
      expect(instance.ability).to eq ability
    end
  end

  describe '#files' do
    subject(:files) { instance.files }
    let(:paths) { files.map(&:path) }

    let(:base_path) do
      [request.public_body.name, request.url_title].join(' - ')
    end

    before do
      allow(InfoRequest::Export::Csv).to receive(:new).
        with(info_requests).
        and_return(double(:csv, to_csv: 'CSV_DATA'))
    end

    around do |example|
      travel_to Time.utc(2019, 11, 18, 10, 30)
      example.call
      travel_back
    end

    it 'generates list of zippable files' do
      is_expected.to all(be_a zippable_file)
    end

    it 'includes the contents CSV at the root' do
      is_expected.to include(zippable_file.new('CONTENTS.csv', 'CSV_DATA'))
    end

    context 'when the info request has been sent' do
      let(:event) { FactoryBot.create(:sent_event, info_request: request) }
      let(:message) { event.outgoing_message }

      context 'can read message' do
        before { ability.can :read, message }

        it 'includes outgoing message' do
          expect(paths).to include(
            "#{base_path}/2019-11-04-103000/outgoing_#{message.id}.txt"
          )
        end
      end

      context 'cannot read message' do
        before { ability.cannot :read, message }

        it 'does not include outgoing message' do
          expect(paths).not_to include(
            "#{base_path}/2019-11-04-103000/outgoing_#{message.id}.txt"
          )
        end
      end
    end

    context 'when the info request has responses' do
      let(:event) { FactoryBot.create(:response_event, info_request: request) }
      let(:message) { event.incoming_message }

      context 'can read message' do
        before { ability.can :read, message }

        it 'includes incoming message' do
          expect(paths).to include(
            "#{base_path}/2019-11-11-103000/incoming_#{message.id}.txt"
          )
        end
      end

      context 'cannot read message' do
        before { ability.cannot :read, message }

        it 'does not include incoming message' do
          expect(paths).not_to include(
            "#{base_path}/2019-11-11-103000/incoming_#{message.id}.txt"
          )
        end
      end
    end

    context 'when the info request has attachments' do
      let(:event) do
        FactoryBot.create(
          :response_event, :with_attachments, info_request: request
        )
      end

      let(:message) { event.incoming_message }
      let(:attachment) { message.get_attachments_for_display.first }

      let(:attachment_path) do
        "#{base_path}/2019-11-11-103000/attachments-#{message.id}/" \
          "#{attachment.display_filename}"
      end

      context 'can read message and attachment' do
        before do
          ability.can :read, message
          ability.can :read, attachment
        end

        it 'includes attachments' do
          expect(paths).to include(attachment_path)
        end
      end

      context 'cannot read attachment' do
        before do
          ability.can :read, message
          ability.cannot :read, attachment
        end

        it 'does not include attachments' do
          expect(paths).not_to include(attachment_path)
        end
      end

      context 'when the attachment body cannot be loaded' do
        before do
          ability.can :read, message
          ability.can :read, FoiAttachment

          allow_any_instance_of(FoiAttachment).to receive(:body).
            and_wrap_original do |original, *args|
              raise FoiAttachment::MissingError if
                original.receiver.id == attachment.id

              original.call(*args)
            end
        end

        it 'includes a placeholder in place of the attachment' do
          expect(files).to include(
            zippable_file.new(attachment_path, 'EXPORT_ERROR')
          )
        end
      end

      context 'when a censor rule redacts an attachment filename' do
        before do
          ability.can :read, message
          ability.can :read, attachment
        end

        it 'uses the redacted filename in the zip path' do
          request.censor_rules.create!(
            text: 'interesting', replacement: 'REDACTED',
            last_edit_editor: 'unknown', last_edit_comment: 'none'
          )

          attachment_dir =
            "#{base_path}/2019-11-11-103000/attachments-#{message.id}"

          expect(paths).to include("#{attachment_dir}/REDACTED.pdf")
          expect(paths).not_to include("#{attachment_dir}/interesting.pdf")
        end
      end
    end

    context 'with many info requests' do
      let(:other_request) { FactoryBot.create(:info_request) }

      let(:info_requests) do
        InfoRequest.where(id: [request.id, other_request.id])
      end

      before { ability.can :read, OutgoingMessage }

      it 'includes messages from each info request' do
        expect(paths).to include(
          a_string_including("#{request.url_title}/"),
          a_string_including("#{other_request.url_title}/")
        )
      end
    end
  end

  describe '#name' do
    subject { instance.name }

    context 'with a filename' do
      let(:instance) do
        described_class.new(
          info_requests, ability: ability, filename: 'export-2019.zip'
        )
      end

      it { is_expected.to eq 'export-2019.zip' }
    end

    context 'without a filename' do
      it 'returns a timestamped default' do
        travel_to Time.utc(2019, 11, 18, 10, 30)
        is_expected.to eq 'requests-export-2019-11-18-103000.zip'
        travel_back
      end
    end
  end

  describe '#to_file' do
    let(:path) { Rails.root.join('tmp', "zip_many_spec_#{SecureRandom.hex}") }

    after { FileUtils.rm_f(path) }

    it 'writes the zip to the given path' do
      ability.can :read, OutgoingMessage
      instance.to_file(path)

      entries = Zip::File.open(path) { |zip| zip.entries.map(&:name) }
      expect(entries).to include('CONTENTS.csv')
    end
  end
end
