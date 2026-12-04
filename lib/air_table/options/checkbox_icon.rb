module AirTable
  module Options
    class CheckboxIcon 
      attr_reader :icon, :color

      DEFAULT_COLOR = AirTable::Constants::Colors::GREEN_BRIGHT
      DEFAULT_ICON = AirTable::Constants::Icons::CHECK

      def initialize(icon: DEFAULT_ICON, color: DEFAULT_COLOR)

        #
        # The color of the icon represented by the checkbox
        @color = color

        #
        # The icon itself
        @icon = icon
      end
    end
  end
end