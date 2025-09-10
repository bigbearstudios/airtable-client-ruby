module AirTable
  module Adapters

    ##
    # Provides an overridable interface for HTTP Adapters. This can be useful
    # if someone wishes to use something over NET::HTTP which is provided by
    # ruby and isn't as flexable as something like Faraday
    class Adapter

      def initialize(api_key)
        @api_key = api_key
      end

      ##
      # Runs a single get request against the url with the provided params
      def get(url, query_params)
        raise 'AirTable::Adapters::Adapter#get - override required'
      end

      ##
      # Runs a single patch request against the url with the provided params
      def patch(url, params)
        raise 'AirTable::Adapters::Adapter#patch - override required'
      end

      ##
      # Runs a single post request against the url with the provided params
      def post(url, params)
        raise 'AirTable::Adapters::Adapter#post - override required'
      end

      protected

      def _validate_response(response_code, response_body)
        # TODO
        # Handle retries
        # Handle rate limiting

        raise "AirTable::Adapters::Adapter#_validate_and_parse_response - Bad Response: #{response_code}, #{response_body}" unless response_code === '200'
      end
    end
  end 
end