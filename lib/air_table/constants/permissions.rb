# frozen_string_literal: true

module AirTable
  module Constants

    ##
    # The permissions avalible across AirTable
    module Permissions
      NONE = 'none'
      READ = 'read'
      COMMENT = 'comment'
      EDIT = 'edit'
      CREATE = 'create'

      #
      # Exposes all of the constant values of Permissions in a single array
      def all
        @all ||= AirTable::Constants::Permissions.constants.map do |sym|
          AirTable::Constants::Permissions.const_get(sym)
        end
      end

      module_function(:all)
    end
  end
end