module AirTable
  module Collections
    
    ##
    # 
    class Bases < AirTable::Collections::Collection
      def find_by_name(name)
        @models.find { |m| m.name === name }
      end
    end
  end
end