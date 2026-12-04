module Fixtures 
  def fixture_valid_api_key
    'abbbbccccddddeeefff12345'
  end

  def fixture_valid_base_json
    {
      'id' => 'id',
      'name' => 'Name',
      'permissionLevel' => 'none'
    }
  end
end

# module Fixtures
#   def create_test_table
#     base = AirTable::Resources::Base.new(load_base_schema_fixture)
#     AirTable::Resources::Table.new(load_table_schema_fixture, base_id: base.id)
#   end

#   def load_bases_schema_fixture
#     @bases_schema_fixture ||= File.read("spec/fixtures/air_table/bases_schemas.json")

#     JSON.parse(@bases_schema_fixture)
#   end

#   def load_base_schema_fixture
#     load_bases_schema_fixture['bases'].first
#   end

#   def load_tables_schema_fixture
#     @tables_schema_fixture ||= File.read("spec/fixtures/air_table/tables_schemas.json")

#     JSON.parse(@tables_schema_fixture)
#   end

#   def load_table_schema_fixture
#     load_tables_schema_fixture['tables'].first
#   end

#   def load_records_fixture
#     @records_fixture ||= File.read("spec/fixtures/air_table/records.json")

#     JSON.parse(@records_fixture)
#   end

#   def load_record_fixture
#     load_records_fixture['records'].first
#   end
# end