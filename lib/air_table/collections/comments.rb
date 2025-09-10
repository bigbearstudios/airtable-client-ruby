module AirTable
  module Collections

    ##
    # 
    class Comments < AirTable::Collections::Collection
      def initialize(owner: nil, as: nil)
        super(owner: owner, type_reference: 'comments')

        ##
        # The owner of 
        @record = record

        ##
        # The record class. This allows overriding of the base
        # AirTable::Resources::Record when it comes to build the 
        # records
        @record_class = as || AirTable::Resources::Record
      end

      def find_by_name(name)
        @resources.find { |resource| resource.name === name }
      end
    end
  end
end