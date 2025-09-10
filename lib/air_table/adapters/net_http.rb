module AirTable
  module Adapters
    class NetHTTP < AirTable::Adapters::Adapter

      def get(url, query_params = {})
        uri = _create_uri(url, query_params)

        request = Net::HTTP::Get.new(uri, _required_headers)
        response = Net::HTTP.start(uri.host, uri.port, :use_ssl => true) { |http| http.request(request) }

        _validate_response(response.code, response.body)

        JSON.parse(response_body)
      end

      def patch(url, body = {}, query_params: {})
        uri = _create_uri(url, query_params)

        request = Net::HTTP::Patch.new(uri.path, _required_headers).tap do |r|
          r.body = body.to_json
        end

        response = Net::HTTP.start(uri.host, uri.port, :use_ssl => true) { |http| http.request(request) }

        _validate_response(response.code, response.body)

        return true
      end

      private

      def _required_headers
        { 
          'Content-Type': 'application/json',
          'Authorization': "Bearer #{@api_key}"
        }
      end

      ##
      # 
      def _create_uri(url, query_params = nil)
        URI.parse(url).tap do |uri|
          uri.query = URI.encode_www_form(query_params.compact) unless query_params.nil?
        end
      end
    end
  end
end