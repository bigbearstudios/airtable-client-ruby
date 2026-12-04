# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AirTable::Errors do
  describe 'InvalidPermissionError' do
    it do 
      expect(AirTable::Errors::InvalidPermissionError.new.message)
        .to eq('AirTable: Invalid Permission passed. Must be one of: edit, create, none, read, comment')
    end
  end
end