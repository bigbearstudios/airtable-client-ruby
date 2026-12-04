# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AirTable::Constants::EndPoints do
  describe '#bases' do
    it 'should return the bases end-point' do
      expect(described_class.bases).to eq('https://api.airtable.com/v0/meta/bases')
    end
  end

  describe '#views' do
    it 'should return the views end-point with the embedded ids' do
      expect(described_class.views('view_id')).to eq('https://api.airtable.com/v0/meta/bases/view_id/views')
    end
  end

  describe '#tables' do
    it 'should return the tables end-point with the embedded ids' do
      expect(described_class.tables('base_id')).to eq('https://api.airtable.com/v0/meta/bases/base_id/tables')
    end
  end

  describe '#table' do
    it 'should return the table end-point with the embedded ids' do
      expect(described_class.table('base_id', 'table_id')).to eq('https://api.airtable.com/v0/meta/bases/base_id/tables/table_id')
    end
  end

  describe '#record' do
    it 'should return the record end-point with the embedded ids' do
      expect(described_class.record('base_id', 'table_id', 'record_id')).to eq('https://api.airtable.com/v0/base_id/table_id/record_id')
    end
  end

  describe '#records' do
    it 'should return the record end-point with the embedded ids' do
      expect(described_class.records('base_id', 'table_id')).to eq('https://api.airtable.com/v0/base_id/table_id')
    end
  end
end