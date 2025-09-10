module AirTable
  module Models
    module Fields
      class MultipleCollaborators < Field

        def initialize(id: nil, name: nil, description: nil)
          super(id: id, name: name, description: description, type: 'multipleCollaborators')
        end

        def build_attribute(data)
          data.map do |d|
            AirTable::Attributes::User.new(
              id: d['id'],
              name: d['name'],
              email: d['email']
            )
          end
        end
      end
    end
  end
end