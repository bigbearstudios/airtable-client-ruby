module AirTable
  module Collections
      
    ##
    # The abstract collection. Each collection acts as a collection of a given 'Model'
    # and has the ability to build said 'Model' with data provided
    # 
    class Collection
      include Enumerable

      attr_reader :offset

      def initialize(owner: nil)

        ##
        # The owner of the collection
        @owner = owner

        ##
        # The collection of models
        @models = []

        ##
        # The last known offset which was used to get these resources. Not all collections allow the
        # use of this offset as AirTable doesn't support them across all models
        @offset = nil
      end

      def << (value)
        @models << value
      end 

      ##
      # Allows iteration of the collection via .each
      def each(&block)
        @models.each(&block)
      end

      ##
      # Returns the first item found from the @models array with the matching id
      def find_by_id(id)

        # TODO Add a ! version of this which does like rails
        @models.find { |resource| resource.id === id }.tap do |found|
          raise "AirTable::Collections::Collection - Resource could not be found with the id: #{id}" if found.nil?
        end
      end

      # ##
      # # Returns a collection of the next items
      # def next
      # end

      # ##
      # # Is there more items to load?
      # def more?
      # end

      def inspect
        "#<#{self.class.name} @offset=#{@offset.inspect} @models=#{@models.inspect}>"
      end

      ##
      # Sets the offset. This will transform the offset into false if its nil?, otherwise will set
      # the offset. This is an internal method and should be used with caution.
      def _set_offset(offset)
        @offset = (offset.nil? || offset.empty?) ? nil : offset
      end

      protected
    end
  end
end