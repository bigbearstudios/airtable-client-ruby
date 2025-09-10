module AirTable
  module Models
    class Table < AirTable::Models::Model

      ##
      # The static functionality which allows 'Table classes' to be created in a ActiveRecord
      # style manner
      class << self

      end

      attr_reader :name, :description, :primary_field_id, :base_id

      def initialize(base_id: nil, id: nil, name: nil, primary_field_id: nil, description: '', client: nil, fields: nil, views: nil)
        super(id: id, client: client)

        # TODO 
        # Do we need any validation here?

        ##
        # The base_id
        @base_id = base_id

        ##
        # The name of the table [String], should be a value
        @name = name

        ##
        # The primary field id of the table, should be a value
        @primary_field_id = primary_field_id

        ##
        # The description of the table [String], can be empty
        @description = description

        ##
        # The field (In AirTable language these are the fields)
        @fields = fields || AirTable::Collections::Fields.new

        ##
        # The views
        @views = views || AirTable::Collections::Views.new
      end

      def primary_field
        return nil if @primary_field_id.nil?

        @fields.find_by_id(@primary_field_id)
      end

      def inspect
        "#<#{self.class.name} @id=#{@id.inspect} @name=#{@name.inspect} @description=#{@description.inspect} @primary_field_id=#{@primary_field_id.inspect} @base_id=#{@base_id.inspect} @fields=#{@fields.count} @views=#{@views.count}>"
      end

      ##
      # Returns a single record with the matching id
      # def record(record_id, as: nil)
      #   response = @client.send(:_fetch, record_url(record_id), params: {
      #     returnFieldsByFieldId: false
      #   })

      #   (as || AirTable::Resources::Record).new(response, self)
      # end
      
      ##
      # Returns all of the records for the table. This is an easy of use function
      # which by passes the need for the AirTable::Queries::Records class which allows
      # for more advanced queries
      # def records(view: nil, filter: nil, offset: nil, paginate: false, page_size: 100, as: nil)

      #   # TODO
      #   # Should we validate the filter option here?

      #   @client.send(
      #     :_fetch_resources, 
      #     AirTable::Collections::Records.new(owner: self, as: as),
      #     records_url,
      #     params: {
      #       offset: offset,
      #       page_size: 100,
      #       view: view,
      #       single_request: paginate,
      #       returnFieldsByFieldId: false,
      #       filterbyFormula: filter
      #     }
      #   )
      # end

      def fields
        @fields # Should this return the reference, or a deep copy...
      end

      def views
        @views
      end
      
      def update(name: nil, description: nil)
        raise 'Table#update: update cannot be called on a non-saved table, please save the table first using .save' unless persisted?
        raise 'Table::update: name or description needs to be passed' if name.nil? && description.nil?

        @client.update_table(@id, @base_id, name, description)
      end

      def save
        
        if persisted? # if the table is already saved, only the name / description can be edited
          update(name: @name, description: @description)
        else # Otherwise we can save a brand new table with all of the data

        end
      end

      private

      def record_url(record_id)
        Internal::EndPoints.record(@base_id, @id, record_id)
      end

      def records_url
        @records_url ||= AirTable::Internal::EndPoints.records(@base_id, @id)
      end
    end
  end
end