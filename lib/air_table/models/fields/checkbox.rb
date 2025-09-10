module AirTable
  module Models
    module Fields
      class Checkbox < Field
        def initialize(id: nil, name: nil, description: nil, type: nil, icon_type: nil, color: nil)
          super(id: id, name: name, description: description, type: 'checkbox')

          @icon = AirTable::Options::CheckboxIcon.new(icon: icon_type, color: color)
        end
      end
    end
  end
end