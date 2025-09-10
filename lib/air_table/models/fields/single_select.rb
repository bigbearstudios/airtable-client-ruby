module AirTable
  module Models
    module Fields
      class SingleSelect < Field
        def initialize(id: nil, name: nil, description: nil, choices: [])
          super(id: id, name: name, description: description, type: 'singleSelect')

          #
          # The array of choices avalible to the select
          @choices = choices
        end
      end
    end
  end
end