# frozen_string_literal: true

require 'simplecov'

# SimpleCov Configuration
SimpleCov.start do
  add_filter '/spec/'

  add_group 'Adapters', 'lib/air_table/adapters'
  add_group 'Builders', 'lib/air_table/builders'
  add_group 'Collections', 'lib/air_table/collections'
  add_group 'Constants', 'lib/air_table/constants'
  add_group 'Errors', 'lib/air_table/errors'
  add_group 'Internal', 'lib/air_table/internal'
  add_group 'Models', 'lib/air_table/models'
  add_group 'Options', 'lib/air_table/options'
  add_group 'Queries', 'lib/air_table/queries'
  add_group 'Client', 'lib/air_table/client.rb'
end

require 'airtable_client'

# Support requires
Dir["./spec/support/**/*.rb"].sort.each { |f| require f }

# Setup RSpec
RSpec.configure do |config|
  config.include Fixtures
end