module AirTable
  module Models

    ##
    # The abstract model class. This is a representation of the models which can be returned by
    # AirTable.
    # 
    # Developer Notes
    # This is the core concept behind this library, its uses `concrete` classes to represent all of
    # the concepts which the AirTable API exposes and thus allows full validation of said models.
    class Model

      attr_reader :id

      def initialize(id: nil, client: nil)

        ##
        # The id which represents the resource
        @id = id

        ##
        # The client. This can be nil if the resource hasn't been allocated to a client
        @client = client
      end

      ##
      # Returns true / false if the model is persisted
      def persisted?
        (@id != nil)
      end

      def inspect
        "#<#{self.class.name} @id=#{@id.inspect}>"
      end

      # ##
      # # Saves the model via the linked client and returns true / false if it was successful
      # def save
      #   raise 'AirTable::Resources::Resource - #save must be overridden on any subclassed resource'
      # end

      # ##
      # # Updates the model via the linked client and returns true / false if it was successful
      # def update(attributes)
      #   raise 'AirTable::Resources::Resource - #update must be overridden on any subclasses resource'
      # end

      private

      
    end
  end
end