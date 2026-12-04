module AirTable
  module Internal
    class Validators

      class << self
        def is_valid_name?(name_string)
          return (name_string.nil? || name_string.length == 0) ? false : true
        end

        def is_valid_permission?(permission_string)
          return false if permission_string.nil? || permission_string.length == 0
          return permission_string.include?(permission_string)
        end

        def is_valid_timezone?(timezone_string)
          return false if timezone_string.nil? || timezone_string.length == 0
          return all_valid_timezones.include?(timezone_string)
        end

        def is_valid_description?(description_string)
          return false if description_string.nil?
          return description_string.length <= AirTable::Internal::Validators::MAXIMUM_DESCRIPTION
        end

        def all_valid_permissions
          @all_valid_permissions ||= AirTable::Constants::Permissions.all
        end

        def all_valid_timezones
          @all_valid_timezones ||= AirTable::Constants::TimeZones.all
        end
      end

      ##
      # The maximum length a description can be
      # See: https://airtable.com/developers/web/api/create-table
      MAXIMUM_DESCRIPTION = 20000
    end
  end
end