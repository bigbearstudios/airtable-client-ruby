# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AirTable::Constants::Permissions do

  describe '::NONE' do
    it { expect(described_class::NONE).to eq('none') }
  end

  describe '::READ' do
    it { expect(described_class::READ).to eq('read') }
  end

  describe '::COMMENT' do
    it { expect(described_class::COMMENT).to eq('comment') }
  end

  describe '::EDIT' do
    it { expect(described_class::EDIT).to eq('edit') }
  end

  describe '::CREATE' do
    it { expect(described_class::CREATE).to eq('create') }
  end

  describe '#all' do
    it 'should return all of the avalible colors' do
      expect(described_class.all.count).to eq(5)
    end
  end
end