module AirTable
  module Models
    module Fields
      class Rating < Field
        def initialize(id: nil, name: nil, description: nil, rating: nil)
          super(id: id, name: name, description: description, type: 'rating')

          @rating = rating
        end
      end
    end
  end
end