module AirTable
  module Constants
    #
    # All icons were taken from: https://airtable.com/developers/extensions/api/UI/components/Icon
    module Icons
      TICK = 'tick'
      CHECK = 'check'
      DOT = 'dot'
      FLAG = 'flag'
      HEART = 'heart'
      STAR = 'star'
      THUMBS_UP = 'thumbsUp'
      X_CHECKBOX = 'xCheckbox'

      #
      # Exposes all of the constant values of Icons in a single array
      def all
        @all ||= AirTable::Constants::Icons.constants.map do |sym|
          AirTable::Constants::Icons.const_get(sym)
        end
      end

      module_function(:all)
    end
  end
end