module AirTable
  module Collections

    ##
    #     
    class Fields < AirTable::Collections::Collection
      include Enumerable

      def find_by_name(name)
        @models.find { |field| field.name === name }
      end

      def find_by_parameterized_name(name)
        @models.find do |field| 
          resource.parameterized_name === AirTable::Internal::Inflection.parameterize(name)
        end
      end

      def keys
        return [] if @models.nil?

        @models.map do |field|
          field.name
        end
      end

      protected

      ##
      # Sets the offset. This will transform the offset into false if its nil?, otherwise will set
      # the offset.
      # 
      # Warning. This is an internal method
      def _set_offset(offset)
        raise ''
      end
    end
  end
end