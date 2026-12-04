module AirTable
  module Builders
    class Builder
      def initialize(client: nil, owner: nil)

        ##
        # The client responsible for the builder
        @client = client

        ##
        # 
        @owner = owner
      end

      def build_array(json, collection: nil)
        raise AirTable::Errors::NotImplementedError
      end

      def build_single(json)
        raise AirTable::Errors::NotImplementedError
      end

      protected

      def _build_array(json, collection, type_reference)
        raise AirTable::Errors::MissingJSONBuilderKeyError.new(type_reference) unless json.key?(type_reference)
        raise AirTable::Errors::InvalidJSONArrayError unless json[type_reference].respond_to?(:each)

        (collection).tap do |c|
          json[type_reference].each do |d|
            c << build_single(d)
          end
        end
      end
    end
  end
end