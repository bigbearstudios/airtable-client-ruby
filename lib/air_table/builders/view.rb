module AirTable
  module Builders
    class View < Builder

      TYPE_REFERENCE = 'views'

      def build_array(json, collection: nil)
        (collection || AirTable::Collections::Views.new).tap do |c|
          json[TYPE_REFERENCE].each do |d|
            c << build_single(d)
          end
        end
      end

      def build_single(json)
        AirTable::Models::View.new(
          id: json['id'],
          name: json['name'],
          type: json['type']
        )
      end
    end
  end
end