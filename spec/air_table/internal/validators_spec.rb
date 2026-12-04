# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AirTable::Internal::Validators do

  describe '#is_valid_permission' do
    it { expect(described_class.is_valid_permission?(nil)).to eq(false) }
    it { expect(described_class.is_valid_permission?('none')).to eq(true) }
    it 'should validate all permissions' do
      AirTable::Constants::Permissions.all.each do |permission|
        expect(described_class.is_valid_permission?(permission)).to eq(true)
      end
    end
  end

  describe '#is_valid_timezone?' do
    it { expect(described_class.is_valid_timezone?(nil)).to eq(false) }
    it { expect(described_class.is_valid_timezone?('Africa/Abidjan')).to eq(true) }
    it 'should validate all timezones' do
      AirTable::Constants::TimeZones.all.each do |timezone|
        expect(described_class.is_valid_timezone?(timezone)).to eq(true)
      end
    end
  end

  describe '#is_valid_description?' do
    it { expect(described_class.is_valid_description?(nil)).to eq(false) }
    it { expect(described_class.is_valid_description?('')).to eq(true) }
    it { expect(described_class.is_valid_description?("0" * 19999)).to eq(true) }
    it { expect(described_class.is_valid_description?("0" * 20000)).to eq(true) }
    it { expect(described_class.is_valid_description?("0" * 20001)).to eq(false) }
  end
end