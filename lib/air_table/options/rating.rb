module AirTable
  module Options
    class Rating

      DEFAULT_COLOR = AirTable::Constants::Colors::YELLOW_BRIGHT
      DEFAULT_ICON = 'star'
      DEFAULT_MAX = 0

      def initialize(icon: DEFAULT_ICON, max: DEFAULT_MAX, color: DEFAULT_COLOR)
        @icon = icon
        @max = max
        @color = color
      end
    end
  end
end