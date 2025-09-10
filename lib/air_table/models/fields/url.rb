module AirTable
  module Models
    module Fields
      class Url < Field
        def initialize(id: nil, name: nil, description: nil)
          super(id: id, name: name, description: description, type: 'url')
        end
      end
    end
  end
end