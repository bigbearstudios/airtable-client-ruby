# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AirTable::Adapters::Adapter do

  subject { described_class.new('_test_api_key_') }

  describe '#get' do
    it 'should raise on a nil key' do
      expect{
        subject.get(nil, nil)
      }.to raise_error(AirTable::Errors::NotImplementedError)
    end
  end

  describe '#patch' do
    it 'should raise on a nil key' do
      expect {
        subject.patch(nil, nil)
      }.to raise_error(AirTable::Errors::NotImplementedError)
    end
  end

  describe '#post' do
    it 'should raise on a nil key' do
      expect {
        subject.post(nil, nil)
      }.to raise_error(AirTable::Errors::NotImplementedError)
    end
  end
  
  describe '#validate_api_key?' do
    it 'should raise on a nil key' do
      expect {
        subject.send(:validate_api_key?, nil)
      }.to raise_error(AirTable::Errors::InvalidAPIKeyError)
    end

    it 'should raise on a empty key' do
      expect {
        subject.send(:validate_api_key?, "")
      }.to raise_error(AirTable::Errors::InvalidAPIKeyError)
    end
  end
end