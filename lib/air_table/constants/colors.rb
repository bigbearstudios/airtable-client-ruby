module AirTable
  module Constants
    module Colors

      BLUE_LIGHT2 = 'blueLight2'
      CYAN_LIGHT2 = 'cyanLight2'
      TEAL_LIGHT2 = 'tealLight2'
      GREEN_LIGHT2 = 'greenLight2'
      YELLOW_LIGHT2 = 'yellowLight2'
      ORANGE_LIGHT2 = 'orangeLight2'
      RED_LIGHT2 = 'redLight2'
      PINK_LIGHT2 = 'pinkLight2'
      PURPLE_LIGHT2 = 'purpleLight2'
      GRAY_LIGHT2 = 'grayLight2'
      BLUE_LIGHT1 = 'blueLight1'
      CYAN_LIGHT1 = 'cyanLight1'
      TEAL_LIGHT1 = 'tealLight1'
      GREEN_LIGHT1 = 'greenLight1'
      YELLOW_LIGHT1 = 'yellowLight1'
      ORANGE_LIGHT1 = 'orangeLight1'
      RED_LIGHT1 = 'redLight1'
      PINK_LIGHT1 = 'pinkLight1'
      PURPLE_LIGHT1 = 'purpleLight1'
      GRAY_LIGHT1 = 'grayLight1'
      BLUE_BRIGHT = 'blueBright'
      CYAN_BRIGHT = 'cyanBright'
      TEAL_BRIGHT = 'tealBright'
      GREEN_BRIGHT = 'greenBright'
      YELLOW_BRIGHT = 'yellowBright'
      ORANGE_BRIGHT = 'orangeBright'
      RED_BRIGHT = 'redBright'
      PINK_BRIGHT = 'pinkBright'
      PURPLE_BRIGHT = 'purpleBright'
      GRAY_BRIGHT = 'grayBright'
      BLUE_DARK1 = 'blueDark1'
      CYAN_DARK1 = 'cyanDark1'
      TEAL_DARK1 = 'tealDark1'
      GREEN_DARK1 = 'greenDark1'
      YELLOW_DARK1 = 'yellowDark1'
      ORANGE_DARK1 = 'orangeDark1'
      RED_DARK1 = 'redDark1'
      PINK_DARK1 = 'pinkDark1'
      PURPLE_DARK1 = 'purpleDark1'
      GRAY_DARK1 = 'grayDark1'
      
      #
      # Exposes all of the constant values of Colours in a single array
      def all
        @all ||= AirTable::Constants::Colors.constants.map do |sym|
          AirTable::Constants::Colors.const_get(sym)
        end
      end

      module_function(:all)
    end
  end
end