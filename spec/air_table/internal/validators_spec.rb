# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AirTable::Internal::Validators do
  describe '#is_valid_description?' do
    it { expect(described_class.is_valid_description?(nil)).to eq(false) }
    it { expect(described_class.is_valid_description?('')).to eq(true) }
    it { expect(described_class.is_valid_description?("0" * 19999)).to eq(true) }
    it { expect(described_class.is_valid_description?("0" * 20000)).to eq(true) }
    it { expect(described_class.is_valid_description?("0" * 20001)).to eq(false) }
  end

  describe '#is_valid_timezone?' do
    it { expect(described_class.is_valid_timezone?(nil)).to eq(false) }
  end
end