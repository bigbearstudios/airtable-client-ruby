module AirTable
  module Models
    module Fields
      class Email < Field
        def initialize(id: nil, name: nil, description: nil)
          super(id: id, name: name, description: description, type: 'email')
        end
      end
    end
  end
end