# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AirTable do
  describe '#configure' do
    it 'should yield control' do
      expect { |b| AirTable.configure(&b) }.to yield_control
    end
  end

  describe '#api_key' do
    let(:test_api_key) { 'test_api_key' }

    it 'should be nil as default' do
      expect(AirTable.api_key).to eq(nil)
    end

    it 'should allow the setting of the api_key' do
      AirTable.api_key = test_api_key

      expect(AirTable.api_key).to eq(test_api_key)
    end
  end
end