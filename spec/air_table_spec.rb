# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AirTable do
  describe '#'

  it '' do
    # AirTable.api_key = ''

    # client = AirTable::Client.new

    # client.update_table('appoI1FPU6Cz0ug5N', 'tblb0lVnn0FnX22CT', name: 'API Table', description: 'A Test Description')

    # table = client.find_table_by(base_id: 'appoI1FPU6Cz0ug5N', table_id: 'tblb0lVnn0FnX22CT')

    # table.update()

    # puts table.inspect
    # puts table.primary_field.inspect

    # Bases
    # puts client.bases.inspect
    # puts client.find_base_by(base_id: 'appoI1FPU6Cz0ug5N').inspect
    # puts client.find_base_by(base_name: 'API Test').inspect

    # TODO
    # client.bases.each do |base|
    #   puts base.id
    #   puts base.inspect

    #   base.tables.each do |table|
    #     puts table.id
    #   end
    # end
    # client.tables(base_id: 'appoI1FPU6Cz0ug5N').each do |t|
    #   puts t.fields.keys.inspect
    #   puts t.views
    #   # puts t.fields.keys.inspect
    #   # t.fields.each do |f|
    #   #   puts f.inspect
    #   # end
    # end

    # tables = bases.tables

    # Using the client to find the bases
    # puts client.bases.inspect
    # puts client.find_base_by(base_id: 'appoI1FPU6Cz0ug5N').inspect
    # puts client.find_base_by(base_name: 'API Test').inspect

    # Using the client to find the tables directly via the base_id
    # puts client.tables(base_id: 'appoI1FPU6Cz0ug5N').inspect
    # puts client.tables(base_name: 'API Test').inspect

    # Using the client to find an exact table
    # puts client.find_table_by(base_id: 'appoI1FPU6Cz0ug5N', table_id: 'tblb0lVnn0FnX22CT').inspect
    # puts client.find_table_by(base_id: 'appoI1FPU6Cz0ug5N', table_name: 'Test Table').inspect
    
    # TODO What happens when you ask for a table id which is wrong? or a base id which is wrong?

    # Using the client to iterate through bases, then tables, then fields
    # client.bases.each do |base|
    #   base.tables.each do |table|
    #     table.fields.each do |field|
    #       puts field.inspect
    #     end

    #     table.records.each do |record|
    #         puts record.id
    #     end
    #   end
    # end
    
    # table = client.find_table_by(base_id: 'appoI1FPU6Cz0ug5N', table_id: 'tblb0lVnn0FnX22CT')

    # puts table.record('recF5LqQxJjduYmG0').inspect
  end
end