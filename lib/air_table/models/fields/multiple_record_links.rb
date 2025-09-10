module AirTable
  module Models
    module Fields
      class MultipleRecordLinks < Field
        def initialize(id: nil, name: nil, description: nil, linked_table_id: nil, is_reversed: nil, prefers_single_record_link: nil, inverse_link_field_id: nil)
          super(id: id, name: name, description: description, type: 'multipleRecordLinks')

          @linked_table_id = linked_table_id
          @is_reversed = is_reversed
          @prefers_single_record_link = prefers_single_record_link
          @inverse_link_field_id = inverse_link_field_id
        end
      end
    end
  end
end