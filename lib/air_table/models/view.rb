module AirTable
  module Models
    class View < AirTable::Models::Model
      attr_reader :name, :type

      def initialize(id: nil, name: nil, type: nil)
        super(id: id)

        ##
        # The name of the view
        @name = name
        
        ##
        # The type of the view
        @type = type
      end
    end
  end
end