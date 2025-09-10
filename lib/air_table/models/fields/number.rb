module AirTable
  module Models
    module Fields
      class Number < Field
        def initialize(id: nil, name: nil, description: nil, precision: 0)
          super(id: id, name: name, description: description, type: 'number')

          @precision = precision
        end
      end
    end
  end
end