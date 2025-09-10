# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AirTable::Permissions do
  describe '::NONE' do
    it { expect(AirTable::Permissions::NONE).to eq('none') }
  end

  describe '::READ' do
    it { expect(AirTable::Permissions::READ).to eq('read') }
  end

  describe '::COMMENT' do
    it { expect(AirTable::Permissions::COMMENT).to eq('comment') }
  end

  describe '::EDIT' do
    it { expect(AirTable::Permissions::EDIT).to eq('edit') }
  end

  describe '::CREATE' do
    it { expect(AirTable::Permissions::CREATE).to eq('create') }
  end
end