module AirTable
  module Models
    module Fields
      class CreatedTime < Field
        def initialize(id: nil, name: nil, description: nil, date_format: nil, time_format: nil, time_zone: nil)
          super(id: id, name: name, description: description, type: 'createdTime')

          @date_format = date_format


          @time_format = time_format

          
          @time_zone = time_zone
        end

        def inspect
          vars = self.instance_variables.
            map{|v| "#{v}=#{instance_variable_get(v).inspect}"}.join(", ")
          "<#{self.class}: #{vars}>"
        end
      end
    end
  end
end