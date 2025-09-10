module AirTable
  module Models
    module Fields
      class Duration < Field

        def initialize(id: nil, name: nil, description: nil, duration_format: nil)
          super(id: id, name: name, description: description, type: 'duration')

          @duration_format = duration_format

      
        end
      end
    end
  end
end