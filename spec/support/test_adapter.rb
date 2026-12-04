module Spec
  module Support

    class TestAdapterResponseNotFoundError < StandardError
      def initialize(url)
        super("AirTable: No response avalible in `spec/fixtures/test_adapter.json` for the url: #{url}")
      end
    end

    #
    # The TestAdapter which allows requests to be mimiced using the json stored
    # in: /fixtures/test_adapter.json
    class TestAdapter < AirTable::Adapters::Adapter
      ##
      # Runs a single get request against the url with the provided params
      def get(url, query_params)
        raise TestAdapterResponseNotFoundError.new(url) unless json_fixtures.key?(url)

        json_fixtures[url]
      end

      ##
      # Runs a single patch request against the url with the provided params
      def patch(url, params)

      end

      ##
      # Runs a single post request against the url with the provided params
      def post(url, params)

      end

      private

      def json_fixtures
        @json_fixtures ||= JSON.parse(File.read("spec/fixtures/test_adapter.json"))
      end
    end
  end
end