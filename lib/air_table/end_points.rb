# frozen_string_literal: true

module AirTable

  ##
  # The endpoints provided by AirTable
  # See: https://airtable.com/developers/web/api/introduction
  class EndPoints
    class << self
      
      ##
      # Returns the bases endpoint
      # See: https://airtable.com/developers/web/api/list-bases
      # See: https://airtable.com/developers/web/api/create-base
      def bases
        'https://api.airtable.com/v0/meta/bases'
      end

      ##
      # Returns the views endpoint
      # See: https://airtable.com/developers/web/api/list-views
      def views(base_id)
        "https://api.airtable.com/v0/meta/bases/#{base_id}/views"
      end

      ##
      # Returns the bases schema endpoint
      # See: https://airtable.com/developers/web/api/get-base-schema
      def tables(base_id)
        "https://api.airtable.com/v0/meta/bases/#{base_id}/tables"
      end

      ##
      # Returns the table endpoint
      # See: https://airtable.com/developers/web/api/create-table
      def table(base_id, table_id)
        "https://api.airtable.com/v0/meta/bases/#{base_id}/tables/#{table_id}"
      end

      ##
      # Returns the record endpoint
      def record(base_id, table_id, record_id)
        "https://api.airtable.com/v0/#{base_id}/#{table_id}/#{record_id}"
      end

      ##
      # Returns the records endpoint
      def records(base_id, table_id)
        "https://api.airtable.com/v0/#{base_id}/#{table_id}"
      end
    end
  end
end