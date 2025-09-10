module AirTable
  module Models
    module Fields
      class Percent < Field
        def initialize(id: nil, name: nil, description: nil, precision: 0)
          super(id: id, name: name, description: description, type: 'percent')

          @precision = precision
        end
      end
    end
  end
end