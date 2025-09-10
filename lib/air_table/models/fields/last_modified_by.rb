module AirTable
  module Models
    module Fields
      class LastModifiedBy < Field

        def initialize(id: nil, name: nil, description: nil)
          super(id: id, name: name, description: description, type: 'lastModifiedBy')
        end

        def build_attribute(data)
          AirTable::Attributes::User.new(
            id: data['id'],
            name: data['name'],
            email: data['email']
          )
        end
      end
    end
  end
end