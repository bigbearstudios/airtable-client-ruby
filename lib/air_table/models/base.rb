module AirTable
  module Models
    class Base < AirTable::Models::Model
      attr_reader :permission_level
      attr_accessor :name

      def initialize(id: nil, name: nil, permission_level: AirTable::Permissions::NONE, client: nil)
        super(id: id, client: client)

        ##
        # The name of the base
        @name = name

        ##
        # The permission level which the APIKey has to the base
        @permission_level = permission_level

        ##
        # The tables of the base. This is empty until they have been requested
        @tables = AirTable::Collections::Tables.new

        # unless id.nil?
        #   raise Errors::InvalidPermissionError unless AirTable::Internal::Validators.is_valid_permission?(@permission_level)
        # end
        # raise Errors::InvalidName unless 
      end

      def allows?(permission)
        @permission_level === permission
      end

      def read?
        @permission_level === AirTable::Permissions::READ
      end

      def edit?
        @permission_level === AirTable::Permissions::EDIT
      end

      def create?
        @permission_level === AirTable::Permissions::CREATE
      end

      def comment?
        @permission_level === AirTable::Permissions::COMMENT
      end

      #
      # Returns a Collections::Tables object containing all of the objects returned
      # by the base table schema
      def tables
        @tables = @client.tables(base_id: @id)
      end

      def inspect
        "#<#{self.class.name} @id=#{@id.inspect} @name=#{@name.inspect} @permission_level=#{@permission_level.inspect} @client=#{@client}>"
      end

      def save
        # TODO
        # if persisted?
        #   raise 'AirTable::Resources::Base - '
        # else

        # end
      end

      def update(attributes)
        # TODO Add proper error
        raise 'Unsupported method'
      end

      class Builder
        class << self
      
          # Builds an array of 
          def array_from_json(client, json)
            json[AirTable::Models::Base::TYPE_REFERENCE].map do |d|
              model = AirTable::Models::Base.new(
                id: d['id'],
                name: d['name']
              ).tap do |model|
                model._set_client(client)
              end
            end
          end
        end
      end
    end
  end
end