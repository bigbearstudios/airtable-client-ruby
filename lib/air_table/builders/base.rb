module AirTable
  module Builders
    class Base < Builder

      TYPE_REFERENCE = 'bases'

      def build_array(json, collection: nil)
        (collection || AirTable::Collections::Bases.new).tap do |c|
          json[TYPE_REFERENCE].each do |d|
            c << build_single(d)
          end
        end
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