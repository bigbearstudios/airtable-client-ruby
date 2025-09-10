module AirTable
  module Models
    module Fields
      class SingleLineText < Field
        def initialize(id: nil, name: nil, description: nil)
          super(id: id, name: name, description: description, type: 'singleLineText')
        end
      end
    end
  end
end