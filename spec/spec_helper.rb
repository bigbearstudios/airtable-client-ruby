# frozen_string_literal: true

require 'simplecov'
require 'airtable_client'

# Support requires
Dir["./spec/support/**/*.rb"].sort.each { |f| require f }

# SimpleCov Configuration
SimpleCov.start do
  add_filter '/spec/'
  add_group 'Libraries', '/lib/'
end
