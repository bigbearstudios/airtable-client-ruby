module AirTable
  module Resources

    ##
    # A single record within a table. This is the core storage for all of the attributes
    # which are defined via either a custom schema or the schemas from AirTable
    class Record < AirTable::Models::Model
      def initialize(data, table)
        super(data)

        raise 'AirTable::Resources::Record - A valid table must be passed to Record.new' if table.nil?

        ##
        # The table to which this record belongs, this is always set by the creating table
        @table = table

        ##
        # The created_time, alias to created_at
        @created_time = data['createdTime'] || nil

        ##
        # The attributes. These are build using the field values
        # by default but can be overriden 
        @attributes = build_attributes(data['fields'] || {})
      end

      # ##
      # # Updates the attribute hash. Each of the items is checked against the fields
      # # and then assigned into the @attributes 
      # def update_attributes(attrs = {})
      #   # columned_attributes = build_attributes(attrs)
      # end

      def attributes_with_parameterized_keys

        # Developer Notes
        # We transform the keys here so that we get a copy of the attributes
        @attributes.transform_keys { |k| k }
      end

      ##
      # 
      def attributes_with_field_id_keys
        @attributes.transform_keys { |k| find_table_field_by_parameterized_name(k).id }
      end

      def attributes_with_field_names_keys
        @attributes.transform_keys { |k| find_table_field_by_parameterized_name(k).name }
      end

      ##
      # Returns the value of a single attribute. 
      def attr(name, default: nil)
        key = parameterize_key(name)
        return @attributes[key] if @attributes.key?(key)
        return default
      end

      ##
      # Deletes the record from AirTable. Please note there is no way to undo this change
      def delete
        
      end

      ##
      # Returns AirTable::Collections::Comments collection
      def comments(offset: nil, paginate: false, page_size: 100)
        
      end


      ##
      # Meta access to attributes
      ##

      ##
      # Meta method to find attributes. This attempts the following:
      # - Tries to get the attribute via the parameterized key
      # - Calls super
      def method_missing(name, *args, &block)
        key = parameterize_key(name)
        return @attributes[key] if @attributes.key?(key)

        super
      end

      def [](name)
        key = parameterize_key(name)
        return @attributes[key] if @attributes.key?(key)

        raise "AirTable::Resources::Record - Attributes cannot be found: #{name}, parameterized to: #{key}"
      end

      def respond_to_missing?(method_name, include_private = false)
        key = parameterize_key(method_name)
        return true if @attributes.key?(key)

        super
      end

      class << self
        def build(data, parent, as: nil)
          
        end
      end

      private

      def parameterize_key(k)
        AirTable::Internal::Inflection.parameterize(k)
      end

      def build_attributes(data)

        # In theory we should only be interating over the fields which were asked for and thus could use .map
        # but this protects from the user accidentally requesting all the data and then not having the table_fields
        # to backup the mapping
        {}.tap do |built_attributes|

          # Iterate through the record attributes.
          # We assume the attributes have been requested with: returnFieldsByFieldId: false and thus we can search
          # for the field by name. Need to figure out if any field names is going to cause issues here...
          data.each do |k, v|
            field = find_table_field_by_name(k)

            built_attributes[parameterize_key(k)] = field.build_attribute(v)
          end
        end
      end

      def find_table_field_by_name(name)
        @table.fields.find_by_name(name)
      end

      def find_table_field_by_parameterized_name(name)
        @table.fields.find_by_parameterized_name(name)
      end
    end
  end
end