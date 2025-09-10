module AirTable
  module Collections

    ##
    # 
    class Views < AirTable::Collections::Collection
      def find_by_name(name)
        @views.find { |resource| resource.name === name }
      end

      protected

      def _set_offset(offset)
        raise 'AirTable::Collections::Views - Setting an offset on this collection is an invalid function'
      end
    end
  end
end