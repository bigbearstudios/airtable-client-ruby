module AirTable
  module Builders
    class Field < Builder

      TYPE_REFERENCE = 'fields'

      def build_array(json, collection: nil)
        (collection || Collections::Fields.new).tap do |c|
          json[TYPE_REFERENCE].each do |d|
            c << build_single(d)
          end
        end
      end

      def build_single(json)
        method_reference = TYPE_REFERENCES[json['type'].to_sym]
        method_reference = :generic if method_reference.nil?

        send(method_reference, json)
      end

      protected

      # Developer Notes
      # I suppose we could have just named the methods by the types, worth thinking
      # about if this might cause overlaps in method names. E.g. Would we ever need
      # to name a method the same as the type in the builder?

      ##
      # The type which bind the AirTable types to the internal field methods
      # See: https://airtable.com/developers/web/api/model/field-type
      # See: https://airtable.com/developers/web/api/field-model
      TYPE_REFERENCES = {
        autoNumber: :build_auto_number,
        barcode: :build_barcode,
        checkbox: :build_checkbox,
        createdTime: :build_created_time,
        currency: :build_currency,
        dateTime: :build_date_time,
        date: :build_date,
        duration: :build_duration,
        email: :build_email,
        formula: :build_formula,
        lastModifiedBy: :build_last_modified_by,
        multipleAttachments: :build_multiple_attachments,
        multipleCollaborators: :build_mutiple_collaborators,
        multipleRecordLinks: :build_multiple_record_links,
        multipleSelects: :build_multiple_selects,
        multilineText: :build_mutli_line_text,
        number: :build_number,
        percent: :build_percent,
        phoneNumber: :build_phone_number,
        rating: :build_rating,
        richText: :build_rich_text,
        singleCollaborator: :build_single_collaborator,
        singleLineText: :build_single_line_text,
        singleSelect: :build_single_select,
        url: :build_url
      }

      # Developer Notes
      # Rather than making a seperate builder per field type which just seemed overkill
      # all of the field types are represented as a method

      def build_generic(json)
        puts 'Building Generic...'
        puts json
      end

      # Developer TODO
      # We can probably clean this up a bit and stop the large amount of repetition but
      # at the moment we can roll with this and clean it up when refactoring the fields

      def build_auto_number(json)
        Models::Fields::AutoNumber.new(
          id: json['id'],
          name: json['name'],
          description: json['description']
        )
      end

      def build_barcode(json)
        Models::Fields::Barcode.new(
          id: json['id'],
          name: json['name'],
          description: json['description']
        )
      end

      def build_checkbox(json)
        Models::Fields::Checkbox.new(
          id: json['id'],
          name: json['name'],
          description: json['description'],
          type: json['type'],
          icon_type: json['options']['icon'],
          color: json['options']['color']
        )
      end

      def build_created_time(json)
        Models::Fields::CreatedTime.new(
          id: json['id'],
          name: json['name'],
          description: json['description'],
          date_format: build_date_format_option(json),
          time_format: build_time_format_option(json),
          time_zone: Internal::Utilities.find_or_default_from_hash(json, 'options.result.options.timeZone')
        )
      end

      def build_currency(json)
        Models::Fields::Currency.new(
          id: json['id'],
          name: json['name'],
          description: json['description'],
          precision: json['options']['precision'],
          symbol: json['options']['symbol']
        )
      end

      def build_date_time(json)
        Models::Fields::DateTime.new(
          id: json['id'],
          name: json['name'],
          description: json['description'],
          date_format: build_date_format_option(json),
          time_format: build_time_format_option(json),
          time_zone: json['options']['timeZone']
        )
      end

      def build_date(json)
        Models::Fields::Date.new(
          id: json['id'],
          name: json['name'],
          description: json['description'],
          date_format: build_time_format_option(json)
        )
      end

      def build_duration(json)
        Models::Fields::Duration.new(
          id: json['id'],
          name: json['name'],
          description: json['description'],
          duration_format: json['options']['durationFormat']
        )
      end

      def build_email(json)
        Models::Fields::Email.new(
          id: json['id'],
          name: json['name'],
          description: json['description']
        )
      end

      def build_formula(json)
        Models::Fields::Formula.new(
          id: json['id'],
          name: json['name'],
          description: json['description'],
          is_valid: Internal::Utilities.find_or_default_from_hash(json, 'options.isValid'),
          formula: Internal::Utilities.find_or_default_from_hash(json, 'options.formula'),
          referenced_field_ids: Internal::Utilities.find_or_default_from_hash(json, 'options.referencedFieldIds'),
          result: build_single(Internal::Utilities.find_or_default_from_hash(json, 'options.result'))
        )
      end

      def build_last_modified_by(json)
        Models::Fields::LastModifiedBy.new(
          id: json['id'],
          name: json['name'],
          description: json['description']
        )
      end

      def build_multiple_attachments(json)
        Models::Fields::MultipleAttachments.new(
          id: json['id'],
          name: json['name'],
          description: json['description'],
          is_reversed: json['options']['isReversed']
        )
      end

      def build_mutiple_collaborators(json)
        Models::Fields::MultipleCollaborators.new(
          id: json['id'],
          name: json['name'],
          description: json['description']
        )
      end

      def build_multiple_record_links(json)
        Models::Fields::MultipleRecordLinks.new(
          id: json['id'],
          name: json['name'],
          description: json['description'],
          linked_table_id: Internal::Utilities.find_or_default_from_hash(json, 'options.linkedTableId'),
          is_reversed: Internal::Utilities.find_or_default_from_hash(json, 'options.isReversed'),
          prefers_single_record_link: Internal::Utilities.find_or_default_from_hash(json, 'options.prefersSingleRecordLink'),
          inverse_link_field_id: Internal::Utilities.find_or_default_from_hash(json, 'options.inverseLinkFieldId'),
        )
      end

      def build_multiple_selects(json)
        Models::Fields::MultipleSelects.new(
          id: json['id'],
          name: json['name'],
          description: json['description'],
          choices: build_choices_array(json['options']['choices'])
        )
      end

      #
      # Builds an array of choices from the JSON data provided.
      # Follows the format of: [{ id: '', name: '', color: '' }]
      def build_choices_array(json_arr)
        return [] unless json_arr && json_arr.kind_of?(Array)

        json_arr.each do |c|
          Options::Choice.new(
            id: c['id'],
            name: c['name'],
            color: c['color']
          )
        end
      end

      def build_mutli_line_text(json)
        Models::Fields::MultiLineText.new(
          id: json['id'],
          name: json['name'],
          description: json['description']
        )
      end

      def build_number(json)
        Models::Fields::Number.new(
          id: json['id'],
          name: json['name'],
          description: json['description'],
          precision: json['options']['precision']
        )
      end

      def build_percent(json)
        Models::Fields::Percent.new(
          id: json['id'],
          name: json['name'],
          description: json['description'],
          precision: json['options']['precision']
        )
      end

      def build_phone_number(json)
        Models::Fields::PhoneNumber.new(
          id: json['id'],
          name: json['name'],
          description: json['description']
        )
      end

      def build_rating(json)
        Models::Fields::Rating.new(
          id: json['id'],
          name: json['name'],
          description: json['description'],
          rating: build_rating_option(json)
        )
      end

      def build_rich_text(json)
        Models::Fields::RichText.new(
          id: json['id'],
          name: json['name'],
          description: json['description']
        )
      end

      def build_single_collaborator(json)
        Models::Fields::SingleCollaborator.new(
          id: json['id'],
          name: json['name'],
          description: json['description']
        )
      end

      def build_single_line_text(json)
        Models::Fields::SingleSelect.new(
          id: json['id'],
          name: json['name'],
          description: json['description']
        )
      end

      def build_single_select(json)
        Models::Fields::SingleSelect.new(
          id: json['id'],
          name: json['name'],
          description: json['description'],
          choices: build_choices_array(json['options']['choices'])
        )
      end

      def build_url(json)
        Models::Fields::Url.new(
          id: json['id'],
          name: json['name'],
          description: json['description']
        )
      end

      def build_date_format_option(json)
        format_json = json['options']['dateFormat']

        return nil if format_json.nil?
        return Options::DateFormat.new(
          name: format_json['name'],
          format: format_json['format']
        )
      end

      def build_time_format_option(json)
        format_json = json['options']['timeFormat']

        return nil if format_json.nil?
        return Options::TimeFormat.new(
          name: format_json['name'],
          format: format_json['format']
        )
      end

      def duration_format_option(json)
        format_json = json['options']['durationFormat']

        return nil if format_json.nil?
        return Options::DurationFormat.new(
          format: format_json 
        )
      end

      def build_rating_option(json)
        format_json = json['options']

        return nil if format_json.nil?
        return Options::Rating.new(
          icon: format_json['icon'],
          max: format_json['max'],
          color: format_json['color'],
        )
      end
    end 
  end
end