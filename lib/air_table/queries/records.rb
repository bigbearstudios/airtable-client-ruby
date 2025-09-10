module AirTable
  module Queries

    ##
    # Allows easier querying of records. This stops the user having to maintain large
    # lists of params which cannot be easily validated. This backs up the assumptions based on:
    # https://airtable.com/developers/web/api/list-records
    class Records
      def initialize
        @time_zone = nil

        @user_locale = nil

        @page_size = 100

        @max_records = nil
        
        @offset = nil

        @view = nil

        @sort = nil

        @filter_by_formula = nil

        @cellFormat = nil

        @fields = nil

        @return_fields_by_field_id = nil

        @record_metadata = nil
      end
    end
  end
end