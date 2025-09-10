module AirTable
  module Options
    class Choice 
      attr_reader :id, :name, :color

      def initialize(id: nil, name: nil, color: nil)

        #
        # The id of the choice
        @id = id

        #
        # The name of the choice
        @name = name

        #
        # The color of the choice
        @color = color
      end
    end
  end
end