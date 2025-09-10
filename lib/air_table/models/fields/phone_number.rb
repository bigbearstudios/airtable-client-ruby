module AirTable
  module Models
    module Fields
      class PhoneNumber < Field
        def initialize(id: nil, name: nil, description: nil)
          super(id: id, name: name, description: description, type: 'phoneNumber')
        end
      end
    end
  end
end