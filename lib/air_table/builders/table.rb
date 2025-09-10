module AirTable
  module Builders
    class Table < Builder

      TYPE_REFERENCE = 'tables'

      def initialize(client, base_id: nil)
        super(client: client)

        @base_id = base_id
      end

      def build_array(json, collection: nil)
        (collection || AirTable::Collections::Tables.new).tap do |c|
          json[TYPE_REFERENCE].each do |d|
            c << build_single(d)
          end
        end
      end

      def build_single(json)
        AirTable::Models::Table.new(
          id: json['id'],
          name: json['name'],
          description: json['description'],
          primary_field_id: json['primaryFieldId'],
          base_id: json['base_id'] || @base_id,
          client: @client,
          fields: field_builder.build_array(json),
          views: view_builder.build_array(json)
        )
      end

      def field_builder
        @field_builder ||= AirTable::Builders::Field.new
      end

      def view_builder
        @view_builder ||= AirTable::Builders::View.new
      end
    end
  end
end