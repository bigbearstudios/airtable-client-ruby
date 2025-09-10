module AirTable
  module Options
    class TimeFormat

      class << self
        def twelve_hour
          TimeFormat.new(name: '24hour', format: 'HH:mm')
        end

        def twenty_four_hour
          TimeFormat.new(name: '12hour', format: 'h:mma')
        end
      end

      def initialize(name: nil, format: nil)

        #
        # The name of the time format
        @name = name

        #
        # The format
        @format = format
      end
    end
  end
end