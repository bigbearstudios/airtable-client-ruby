module AirTable
  module Adapters

    ##
    # Provides an overridable interface for HTTP Adapters. This can be useful
    # if someone wishes to use something over NET::HTTP which is provided by
    # ruby and isn't as flexable as something like Faraday
    class Adapter

      def initialize(api_key)
        @api_key = api_key

        validate_api_key?(api_key)
      end

      ##
      # Runs a single get request against the url with the provided params
      def get(url, query_params)
        raise AirTable::Errors::NotImplementedError
      end

      ##
      # Runs a single patch request against the url with the provided params
      def patch(url, params)
        raise AirTable::Errors::NotImplementedError
      end

      ##
      # Runs a single post request against the url with the provided params
      def post(url, params)
        raise AirTable::Errors::NotImplementedError
      end

      protected

      ##
      # Validates the api_key which is passed. This will raise upon an invalid or empty api_key 
      # being found
      def validate_api_key?(api_key)
        # TODO Add a check on the actual APIKey itself?
        if api_key.nil? || api_key.empty?
          raise AirTable::Errors::InvalidAPIKeyError
        end
      end

      def handle_response_code(response_code)
        # TODO
        # Handle other response codes. See Constants::StatusCodes
        # Handle retries
        # Handle rate limiting
        #
        return true if response_code === '200'

        # raise "AirTable::Adapters::Adapter#_validate_and_parse_response - Bad Response: #{response_code}, #{response_body}" unless response_code === '200'
      end
    end
  end 
end