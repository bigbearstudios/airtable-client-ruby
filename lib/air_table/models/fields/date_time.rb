module AirTable
  module Models
    module Fields
      class DateTime < Field
        def initialize(id: nil, name: nil, description: nil, time_format: nil, date_format: nil, time_zone: )
          super(id: id, name: name, description: description, type: 'dateTime')

          @time_format = time_format
          @date_format = date_format
        end

        def build_attribute(attr_data)
          ::DateTime.parse(attr_data)
        end
      end
    end
  end
end