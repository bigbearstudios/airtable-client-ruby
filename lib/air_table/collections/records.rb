module AirTable
  module Collections

    ##
    # 
    class Records < AirTable::Collections::Collection
      def initialize(owner: nil, as: nil)
        super(type_reference: 'records', owner: owner)

        ##
        # The table which is the owner of these records
        @table = table

        ##
        # The record class. This allows overriding of the base
        # AirTable::Resources::Record when it comes to build the 
        # records
        @record_class = as || AirTable::Resources::Record
      end

      def find_by_name(name)
        @resources.find { |resource| resource.name === name }
      end

      protected

      def _build_resource(client, data)
        @record_class.new(data, @owner).tap do |base|
          base.send(:_set_client, client)
        end
      end
    end
  end
end