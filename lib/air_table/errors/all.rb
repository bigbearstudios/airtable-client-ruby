module AirTable
  module Errors

    class MissingJSONBuilderKeyError < StandardError
      def initialize(type_reference)
        super("AirTable: The json passed to the builder has no type key - #{type_reference}")
      end
    end

    class InvalidJSONArrayError < StandardError
      def initialize
        super('AirTable: The json passed to build_array does not contain an iteratable array')
      end
    end

    class InvalidPermissionError < StandardError
      def initialize
        super("AirTable: Invalid Permission passed. Must be one of: #{AirTable::Constants::Permissions.all.join(', ')}")
      end
    end

    class InvalidAPIKeyError < StandardError
      def initialize
        super('AirTable: Invalid APIKey. Please provide an api_key or set AirTable.api_key')
      end
    end

    class NotImplementedError < NotImplementedError
      def initialize
        super('AirTable: subclass must implement method')
      end
    end

    class ResourceNotFound < StandardError
      def initialize(resource_id)
        super("AirTable: Resource could not be found with the id: #{resource_id}")
      end
    end
  end
end