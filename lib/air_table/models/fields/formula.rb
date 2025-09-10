module AirTable
  module Models
    module Fields
      class Formula < Field
        def initialize(id: nil, name: nil, description: nil, is_valid: false, formula: nil, referenced_field_ids: [], result: nil)
          super(id: id, name: name, description: description, type: 'formula')

          @is_valid = is_valid

          @formula = formula

          @referenced_field_ids = referenced_field_ids

          @result = result
        end
      end
    end
  end
end