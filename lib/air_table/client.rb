require 'net/http'

module AirTable
  
  ##
  # The AirTable client.
  class Client

    ##
    # Creates a new client
    def initialize(api_key = nil, adapter_class: AirTable::Adapters::NetHTTP, debug: false)

      api_key = api_key || AirTable.api_key

      validate_api_key?(api_key)

      ##
      # Is the client in debug mode?
      @debug = debug      

      ##
      # The adapter which is used to process any requests
      @adapater = adapter_class.new(api_key)

      # Developer Notes
      # The current todos:
      # - Handle the @debug value...not sure what to debug at the moment but I'm sure it can be useful
      # - Handle the caches. This can cache things like bases, tables (Maybe it needs to be options. E.g. cache_bases?)
      # - Handle the responses better. E.g. We just look for 200 at the moment, this should handle retrying due to limits
      # and throw errors where appropriate
    end

    ##
    # Returns a collection of Bases, by default this will return all bases but 1000 can be requested
    # at a time by using paginate: true
    # API Reference: https://airtable.com/developers/web/api/list-bases
    # @param max_records [Boolean] 
    def bases(offset: nil, paginate: false)
      _get_and_build(
        AirTable::EndPoints.bases,
        AirTable::Builders::Base.new(client: self),
        params: { offset: offset },
        paginate: paginate
      )
    end

    ##
    # Returns a collection of Tables, by default this will return all table schemas
    # API Reference: https://airtable.com/developers/web/api/get-base-schema
    def tables(base_id)
      raise 'AirTable::Client#tables - A valid base_id[String] must be provided' if base_id.nil?

      _get_and_build(
        AirTable::EndPoints.tables(base_id),
        AirTable::Builders::Table.new(self, base_id: base_id)
      )
    end

    ##
    # Returns the base with the matching id. Please note this does a client side search through all of your
    # bases as the AirTable API does not offer this functionality. This means that all bases will be loaded before
    # they can be searched which depending on the number of bases can be slow. Its recommended if you just wish to
    # get a table to use the `base_id` via #tables or #table
    def base(base_id)
      raise 'AirTable::Client#base - A valid base_id[String] must be provided' if base_id.nil?

      bases.find_by_id(base_id)
    end

    ## 
    # Returns a single Table object for a given base_id and the table_id. This is the same as calling
    # tables(base_id).find_by_id(table_id) but acts as a useful helper method.
    def table(base_id, table_id)
      raise 'AirTable::Client#table - A valid base_id[String] must be provided' if base_id.nil?
      raise 'AirTable::Client#table - A valid table_id[String] must be provided' if table_id.nil?

      return tables(base_id).find_by_id(table_id)
    end

    ##
    # Updates a table objects name, or description. This is a direct to API method for carrying
    # out the update and will not update any tables already loaded into memory by this or any
    # other client.
    def update_table(base_id, table_id, name: nil, description: nil)
      raise 'AirTable::Client#table - A valid base_id[String] must be provided' if base_id.nil?
      raise 'AirTable::Client#table - A valid table_id[String] must be provided' if table_id.nil?

      _patch(
        AirTable::EndPoints.table(base_id, table_id), 
        params: {
          name: name,
          description: description
        }, 
        remove_nil: true
      )
    end

    protected

    ##
    # Validates the api_key which is passed. This will raise upon an invalid or empty api_key 
    # being found
    def validate_api_key?(api_key)
      # TODO Add a check on the actual APIKey itself?
      if api_key.nil? || api_key.empty?
        raise 'AirTable::Client - Invalid APIKey. Please provide an api_key or set AirTable.api_key='
      end
    end

    ##
    # A recursive method which calls the underlying @adapter.get method using the url and params
    # provided. The response will be ran through the provided builder and either returned
    # or packaged into the provided collection and returned.
    def _get_and_build(url, builder, paginate: false, params: {}, collection: nil)
      json = @adapater.get(url, params)
      offset = json['offset']

      # Build the collection, if nil a brand new collection will be created
      collection = builder.build_array(json, collection: collection)
      collection._set_offset(offset)

      return collection if offset.nil? || offset.empty? || paginate === false
      return _get_and_build(
        url, 
        builder,
        params: params.merge({ offset: offset }),
        paginate: paginate,
        collection: collection
      )
    end

    ##
    # Uses the underlying @adapter to call #patch with the url and the given params.
    def _patch(url, params: {}, remove_nil: false)
      params = params.reject { |v| v.nil? } if remove_nil

      @adapater.patch(url, params)
    end
  end
end