module AirTable
  module Models
    module Fields
      class MultipleAttachments < Field
        def initialize(id: nil, name: nil, description: nil, is_reversed: false)
          super(id: id, name: name, description: description, type: 'multipleAttachments')

          @is_reversed = is_reversed
        end

        def build_attribute(data)
          data.map do |d|
            AirTable::Attributes::Attachment.new(
              id: d['id'],
              url: d['url'],
              filename: d['filename'],
              size: d['size'],
              type: d['type']
            )
          end
        end
      end
    end
  end
end