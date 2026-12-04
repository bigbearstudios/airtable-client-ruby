module AirTable
  module Builders
    class Base < Builder

      TYPE_REFERENCE = 'bases'

      def build_array(json, collection: nil)
        _build_array(json, collection || AirTable::Collections::Bases.new, TYPE_REFERENCE)
      end

      def build_single(json)
        AirTable::Models::Base.new(
          id: json['id'],
          name: json['name'],
          permission_level: json['permissionLevel'],
          client: @client
        )
      end
    end
  end
end