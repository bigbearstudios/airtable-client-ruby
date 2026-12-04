# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AirTable::Constants::Timezones do
  describe '#all' do
    it 'should return all of the avalible timezones' do
      expect(described_class.all.count).to eq(342)
    end
  end
end