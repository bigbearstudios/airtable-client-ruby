module AirTable
  module Collections

    ##
    # 
    class Tables < AirTable::Collections::Collection
      def find_by_name(name)
        @resources.find { |resource| resource.name === name }
      end

      protected

      def _build_resource(client, data)
        AirTable::Resources::Table.new(data).tap do |base|
          base.send(:_set_client, client)
        end
      end
    end
  end
end