# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AirTable::EndPoints do
  describe '#bases' do
    it 'should return the bases end-point' do
      expect(AirTable::EndPoints.bases).to eq('https://api.airtable.com/v0/meta/bases')
    end
  end

  describe '#views' do
    it 'should return the views end-point with the embedded ids' do
      expect(AirTable::EndPoints.views("view_id")).to eq("https://api.airtable.com/v0/meta/bases/view_id/views")
    end
  end
end