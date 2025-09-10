module AirTable
  module Models
    module Fields

      #
      # The abstract Field class. This is the field which is returned by the AirTable
      # schema and is used to house the underlying field data.
      class Field < Model
        attr_reader :name, :parameterized_name

        def initialize(id: nil, name: nil, description: nil, type: nil)
          super(id: id)

          ##
          # The name of the Field
          @name = name

          ##
          # The parameterized name of the Field. See `AirTable::Internal::Inflection` for details
          # on paramterization
          @parameterized_name = AirTable::Internal::Utilities.parameterize_string(@name)

          ##
          # The type of the Field. This is AirTables own type definition. The mappings
          # for these definitions to our Field instances can be found in AirTable::FieldBuilder
          @type = type

          ##
          # The description of the Field
          @description = description
        end

        def build_attribute(attr_data)
          attr_data
        end

        def inspect
          "#<#{self.class.name} @id=#{@id.inspect} @name=#{@name.inspect} @parameterized_name=#{@parameterized_name} @type=#{@type} @description=#{@description}>"
        end
      end
    end
  end
end