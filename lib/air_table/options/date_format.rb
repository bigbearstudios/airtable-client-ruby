module AirTable
  module Options
    class DateFormat
      class << self
        def local
          DateFormat.new(name: 'local', format: 'l')
        end

        def friendly
          DateFormat.new(name: 'friendly', format: 'LL')
        end

        def us
          DateFormat.new(name: 'us', format: 'M/D/YYYY')
        end

        def european
          DateFormat.new(name: 'european', format: 'D/M/YYYY')
        end

        def iso
          DateFormat.new(name: 'iso', format: 'YYYY-MM-DD')
        end
      end

      def initialize(name: nil, format: nil)

        #
        # The name of the date format
        @name = name

        #
        # The format
        @format = format
      end

      def to_hash
        {
          name: @name,
          format: @format
        }
      end
    end
  end
end