# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AirTable::Constants::Icons do
  describe '#all' do
    it 'should return all of the avalible colors' do
      expect(described_class.all.count).to eq(8)
    end
  end
end