require 'spec_helper'

RSpec.describe Admin::ToDoListHelper, type: :helper do
  include Admin::ToDoListHelper

  describe '#todo_list_label' do
    subject { todo_list_label_style(id) }

    context 'when the id is important' do
      let(:id) { described_class::PRIORITY_IMPORTANT.first }
      it { is_expected.to eq('label-important') }
    end

    context 'when the id is warning' do
      let(:id) { described_class::PRIORITY_WARNING.first }
      it { is_expected.to eq('label-warning') }
    end

    context 'when the id is info' do
      let(:id) { described_class::PRIORITY_INFO.first }
      it { is_expected.to eq('label-info') }
    end

    context 'when the id is none' do
      let(:id) { described_class::PRIORITY_NONE.first }
      it { is_expected.to eq('') }
    end

    context 'when the id is not a set priority' do
      let(:id) { 'foo' }
      it { is_expected.to eq('label-important') }
    end
  end

  describe '#paginate_todo_list' do
    subject { helper.paginate_todo_list(PublicBody.all, 'blank-contacts') }

    before do
      allow(helper).to receive(:params).
        and_return(ActionController::Parameters.new(params))
    end

    context 'when the list is open' do
      let(:params) { { list: 'blank-contacts', page: '2' } }
      it { expect(subject.current_page).to eq(2) }
      it { expect(subject.per_page).to eq(20) }
    end

    context 'when another list is open' do
      let(:params) { { list: 'unclassified', page: '2' } }
      it { expect(subject.current_page).to eq(1) }
    end

    context 'when the page is not valid' do
      let(:params) { { list: 'blank-contacts', page: 'abc' } }
      it { expect(subject.current_page).to eq(1) }
    end

    context 'when the page is below 1' do
      let(:params) { { list: 'blank-contacts', page: '-1' } }
      it { expect(subject.current_page).to eq(1) }
    end
  end

  describe '#todo_list_body_class' do
    subject { helper.todo_list_body_class('blank-contacts') }

    before do
      allow(helper).to receive(:params).
        and_return(ActionController::Parameters.new(params))
    end

    context 'when the list is open' do
      let(:params) { { list: 'blank-contacts' } }
      it { is_expected.to eq('accordion-body collapse in') }
    end

    context 'when another list is open' do
      let(:params) { { list: 'unclassified' } }
      it { is_expected.to eq('accordion-body collapse') }
    end
  end
end
