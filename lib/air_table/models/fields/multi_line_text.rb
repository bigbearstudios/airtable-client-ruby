module AirTable
  module Models
    module Fields
      class MultiLineText < Field
        def initialize(id: nil, name: nil, description: nil)
          super(id: id, name: name, description: description, type: 'multilineText')
        end
      end
    end
  end
end