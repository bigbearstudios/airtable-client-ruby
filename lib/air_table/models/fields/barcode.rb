module AirTable
  module Models
    module Fields
      class Barcode < Field
        def initialize(id: nil, name: nil, description: nil)
          super(id: id, name: name, description: description, type: 'barcode')
        end
      end
    end
  end
end