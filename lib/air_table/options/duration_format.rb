module AirTable
  module Options
    class DurationFormat
      def initialize(name: nil, format: nil)

        #
        # The name of the duration format
        @name = name

        #
        # The format
        @format = format
      end
    end
  end
end