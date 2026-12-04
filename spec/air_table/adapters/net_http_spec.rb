# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AirTable::Adapters::NetHTTP do

  subject { described_class.new('_test_api_key_') }

  describe '#_required_headers' do
    it 'should return the headers' do
      expect(subject.send(:_required_headers)).to eq({
        'Content-Type': 'application/json',
        'Authorization': "Bearer _test_api_key_"
      })
    end
  end

  describe '#_build_uri' do
    it 'should' do
      expect(subject.send(:_build_uri, 'https://test.com').class).to eq(URI::HTTPS) }
    end
  end
end