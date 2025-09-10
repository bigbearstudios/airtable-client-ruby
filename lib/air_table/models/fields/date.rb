module AirTable
  module Models
    module Fields
      class Date < Field
        def initialize(id: nil, name: nil, description: nil, date_format: nil)
          super(id: id, name: name, description: description, type: 'dateTime')

          @date_format = date_format
        end

        def build_attribute(attr_data)
          ::Date.parse(attr_data)
        end
      end
    end
  end
end