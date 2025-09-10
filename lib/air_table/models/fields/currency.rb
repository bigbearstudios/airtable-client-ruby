module AirTable
  module Models
    module Fields
      class Currency < Field
        def initialize(id: nil, name: nil, description: nil, precision: 0, symbol: nil)
          super(id: id, name: name, description: description, type: 'currency')

          @precision = precision

          @symbol = symbol
        end
      end
    end
  end
end