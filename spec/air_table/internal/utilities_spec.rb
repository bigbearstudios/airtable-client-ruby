# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AirTable::Internal::Utilities do

  describe '#find_or_default_from_hash' do
    
  end

  describe '#stringify_hash_keys' do
    it 'should convert symbol keys to strings' do
      expect(described_class.stringify_hash_keys({ key: 'value' })).to eq({'key' => 'value'})
    end

    context 'with deep: true' do
      it 'should convert deep hash keys' do
        expect(described_class.stringify_hash_keys({ key: { key: 'value' } }, deep: true)).to eq({
          'key' => { 'key' => 'value' }
        })
      end

      it 'should iterate through arrays and convert deep hash keys' do
        expect(described_class.stringify_hash_keys({ key: [{ key: 'value' }, 'value'] }, deep: true)).to eq({
          'key' => [{ 'key' => 'value' }, 'value']
        })
      end
    end

    it 'should keep strings as string' do
      expect(described_class.stringify_hash_keys({ 'key' => 'value' })).to eq({'key' => 'value'})
    end
  end

  describe '#symbolize_hash_keys' do
    it 'should convert string keys to symbols' do
      new_hash = described_class.symbolize_hash_keys({ 'key': 'value' })
      expect(new_hash[:key]).to eq('value')
    end

    it 'should keep symbols as symbols' do
      new_hash = described_class.symbolize_hash_keys({ key: 'value' })
      expect(new_hash[:key]).to eq('value')
    end

    context 'with deep param = true' do
      it 'should convert string keys to symbols' do
        new_hash = described_class.symbolize_hash_keys({ 'key': { 'key': 'value' } }, deep: true)
        expect(new_hash[:key][:key]).to eq('value')
      end

      it 'should keep symbols as symbols' do
        new_hash = described_class.symbolize_hash_keys({ key: { key: 'value' } }, deep: true)
        expect(new_hash[:key][:key]).to eq('value')
      end
    end
  end

  describe '#parameterize_string' do
    it 'should parameterize the passed value' do
      expect(described_class.parameterize_string('First')).to eq('first')
      expect(described_class.parameterize_string('first Second')).to eq('first_second')
      expect(described_class.parameterize_string('first_Second')).to eq('first_second')
    end

    it 'should allow the separator to be provided' do
      expect(described_class.parameterize_string('First', separator: '-')).to eq('first')
      expect(described_class.parameterize_string('first Second', separator: '-')).to eq('first-second')
      expect(described_class.parameterize_string('first_Second', separator: '-')).to eq('first-second')
    end

    it 'should allow the case to be preserved' do
      expect(described_class.parameterize_string('First', preserve_case: true)).to eq('First')
      expect(described_class.parameterize_string('first Second', preserve_case: true)).to eq('first_Second')
      expect(described_class.parameterize_string('First_Second', preserve_case: true)).to eq('First_Second')
    end
  end

  describe '#find_or_default_from_hash' do
    let(:hash) { { 
      'single_key_one' => 'single_value',
      'multi_key_one' => {
        'single_key_two' => 'mutli_value'
      }
    } }

    it 'should return the value with a single search' do
      expect(described_class.find_or_default_from_hash(hash, 'single_key_one')).to eq('single_value')
    end

    it 'should return the value with a multi search' do
      expect(described_class.find_or_default_from_hash(hash, 'multi_key_one.single_key_two')).to eq('mutli_value')
    end

    it 'should return nil as the default value when a value is not found' do
      expect(described_class.find_or_default_from_hash(hash, 'not_found')).to eq(nil)
    end

    it 'should return the default value when provided when a value is not found' do
      expect(described_class.find_or_default_from_hash(hash, 'not_found', default: 'not_found')).to eq('not_found')
    end
  end
end