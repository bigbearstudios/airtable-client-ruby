module AirTable
  module Models
    module Fields
      class AutoNumber < Field
        def initialize(id: nil, name: nil, description: nil)
          super(id: id, name: name, description: description, type: 'autoNumber')
        end
      end
    end
  end
end