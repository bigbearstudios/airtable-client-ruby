# AirTable Client

## Table of Contents

- [Installation](#installation)
- [Quick Examples](#quick-examples)
- [Complete Guide](#complete-guide)

## Installation

``` ruby

gem 'airtable_client'

```

## Introduction

AirTable Client is a library for querying the [AirTable API](https://airtable.com/developers/web/api/introduction). Please see the [Quick Examples](#quick-examples) for some quick examples of what do expect from this library before diving into the [Complete Guide](#complete-guide) for an indepth look at all of the functionality.

Other libraries which you might want to consider are:

- [AirTable Ruby](https://github.com/Airtable/airtable-ruby)
- [AirRecord](https://github.com/sirupsen/airrecord)

## Quick Start

Below is a couple of examples of how the library allows various different styles of access to suit various applications. 

### Via Client

The client itself can be used to access all types of data without the use of intermidiate classes. This will allow the most direct access to bases, tables, records and so on.

``` ruby

client = AirTable::Client.new('your_api_key')

# Finding all the bases for the api_key provided
client.bases

base = client.find_base_by()

# Finding a given table
table = client.find_table_by('base_id', 'table_id')

```

### Via Intermidiate Classes

You can use intermidiate classes to iterate through the various layers of the AirTable API. 

Below is an example of this:

``` ruby

client = AirTable::Client.new('your_api_key')

client.bases.each do |base|
  base.tables.each do |table|
    table.fields.each do |field|

    end

    table.views.each do |view|

    end

    table.records.each do |record|

    end
  end
end

```

### Via Custom classes

Custom classes can be used in order to extend functionality in a 'ActiveRecord' style DSL, for most people this will be overkill but might be useful if you are integrating AirTable into a large scale Rails application.

The first thing you need when using custom classes is set the API key on the AirTable module, this is required due to the classes managing their own client instance. See [Authentication](#authentication) for a complete guide, but for example:

``` ruby

AirTable.api_key = 'api_key'

```

You can then create your own classes to represent your tables and thus add extended functionality:

``` ruby

class Animal < AirTable::Models::Table
  self.base_id = "base_id"
  self.table_id = "table_id"

  # Has the columns 'Fur Color' & 'Type'

  #
  # prints out a string per animal using the columns 'Fur Color' and 'Type'
  # E.g. A Brown Bear
  def print
    "A #{fur_color} #{type}"
  end
end

```

## Complete Guide

### Authentication

In order to use the API you will need to create an access token via [AirTable Developer Tokens](https://airtable.com/create/tokens). This token can then either be assigned to your client instance via:

``` ruby

# Note this will override any global APIKeys (See below)
client = AirTable::Client.new('your_api_key')

```

or via a Ruby on Rails initalizer. E.g. Using a global APIKey:

``` ruby
  AirTable.configure do |c|
    c.api_key = Rails.application.credentials.air_table_api_key
  end
```

### Classes

<details>
  <summary>Bases</summary>

  #### AirTable::Models::Base

  The base class abstracts all functionality required for the AirTable Base model.

  ##### Attributes

  - id: The id of the base, this will always be present once a base is saved
  - name: The name of the base
  - permission_level: The AirTable::Permissions value for the given base permission level for the requested APIKey

  ##### Methods

  - tables: Requests the tables which belong to this base
  - allows?(permission): Returns true / false if the passed permission is allowed
  - read?: Returns true if read access (or above) is available
  - edit?: Returns true if edit access (or above) is available
  - create?: Returns true if create access (or above) is available
  - comment?: Returns true if comment access (or above) is available

</details>













<!-- 

### Recommendations / Limitations

- Try to use ids over names when searching for resources. It doesn't make the calls any more efficent in most cases but stops you needing to update your client calls when a name changes on your AirTable account.

### Creating a Client

``` ruby

  client = AirTable::Client.new('your_apikey_goes_here')

``` -->


<!-- #### Common Examples

Here is an example where a table with a given base_id / table_id is found, then the records are iterated:

``` ruby
  client = AirTable::Client.new('your_apikey_goes_here')
  table = client.find_table_by(base_id: 'base_id_goes_here', table_id: 'table_id_goes_here')

  table.records.each do |record|
    puts record.name # Record attributes can be accessed via their parameterized field names
  end
``` -->

<!-- #### Bases

Bases can be listed or searched for by id / name. 

``` ruby
  client.bases
  # Returns AirTable::Collections::Resources

  client.bases.find_by_id('id_of_base') 
  # Returns a AirTable::Resources::Base

  client.bases.find_by_name('id_of_name') 
  # Returns a AirTable::Resources::Base

  client.find_base_by(id: 'id_of_base') 
  # Returns a AirTable::Resources::Base. Note this calls .bases internally

  client.find_base_by(name: 'name_of_base') 
  # Returns a AirTable::Resources::Base. Note this calls .bases internally

```

The base can then be queried for the following attributes / methods:

``` ruby
  base.id
  # Returns the id of the base [String]

  base.name
  # Returns the name of the base [String]

  base.permission_level
  # Returns the permission level of the base [String]

  base.read?, base.edit?, base.comment?, base.create?
  # Returns true/false if the permissions are avalible
```

#### Tables

Tables can be accessed from the client which will require a base_id to be passed, or via a base you have already received from a the client:

``` ruby

  client.tables(base_id: 'base_id')
  # Returns AirTable::Collections::Tables

  base.tables
  # Returns AirTable::Collections::Tables
```

You can also find a given table by its base_id and table_id. Please note due to the dependency on the schema, this will perform
a call to 'tables' and then find the table by id / name. 

``` ruby

  client.find_table_by(base_id: 'base_id', table_id: 'table_id')
  client.find_table_by(base_name: 'base_name', table_name: 'table_id')
  # Returns AirTable::Models::Table. Note that id / names can be used interchangeably but it is recommended to use ids where you can

```

The Table can then be queried for the following attributes:

``` ruby
  table.id
  # Returns the id of the table [String]

  table.name
  # Returns the name of the table [String]

  table.base_id
  # Returns the base id of which the table belongs [String]

  table.description
  # Returns the description of the table, '' if not set [String]

  table.fields
  # Returns AirTable::Collections::Fields

  table.views
  # Returns AirTable::Collections::Views

```

##### Records

The Table can be queried for 'records' which is the rows of the AirTable table. This by default will always attempt to get the maximum number of records which are avalible, but this will often result in multiple cals against the API due to AirTables limit of 100 records per call. Below is an example of requesting a set of records with some of the various options:

``` ruby
  table.records
  # Returns AirTable::Collection::Records

  table.records(view: 'view_id')
  # Returns AirTable::Collection::Records, for a given view (id or name)

  table.records(as: MyRecordClass)
  # Returns AirTable::Collection::Records which is filled with instances of MyRecordClass. 
  # This is useful if you want extra functionality such as methods to act upon your records in a object orientated way

  records = table.records(paginate: true, page_size: 10)
  # Returns AirTable::Collection::Records with only the first 10 items, the offset will be set on the collection

  table.records(paginate: true, page_size: 10, offset: records.offset)
  # Returns AirTable::Collection::Records with the next 10 items based on the offset

  table.records(filter: '{Name} = "Name of Filtered Record"')
  # Returns AirTable::Collection::Records which match the filter. This calls AirTables `filterbyFormula`
  # See: https://support.airtable.com/docs/formula-field-reference for more details

```

The following method params are supported by the `records` call: 

- view [String], default nil: The name / id of the view from which the records will be requested
- paginate [String], default false: Should the request be paginated
- offset [String], default nil: The offset which is used for pagination
- page_size, default 100: The number of items per request, limited to 100 by AirTable API
- as, default AirTable::Resources::Record: The class which the records will be instanciated as 

A single record can also be requested by id:

``` ruby
  table.record('id_of_record')
  # Returns a AirTable::Resources::Record

  table.record('id_of_record', as: MyRecordClass)
  # Returns a MyRecordClass instance
```

#### Records -->
<!-- 
### Writing Data

### Collections

Collections are type safe ways to access given data types. Examples of these are:

- AirTable::Collections::Bases
- AirTable::Collections::Fields
- AirTable::Collections::Records
- AirTable::Collections::Tables
- AirTable::Collections::Views

The main purpose of collections is to allow iteration of arrays, while adding extra functionality such as finding / offsets.  -->

## Developers Guide

Below is a quick overview of why the library does what it does, looks how it looks and what it is overall trying to achieve when compared against:

- [Air Record](https://github.com/sirupsen/airrecord)
- [AirTable Ruby](https://github.com/Airtable/airtable-ruby)

This library attempts to bring typed access to the AirTable API. It does this by defining classes for all of the field types, plus resource types. Examples of these can be found in the [Class Structure](#class-structure) section below. This is coupled with the use of the AirTable Table Schemas to allow full read access to Tables / Types without needing to define your own classes unless additional functionality is required while still retaining the type safety / validation of AirTable itself.

### Forking & Issues

Before forking this library to add additional possibly project specific functionality, please make an issue and specify what the required functionality you are looking to achieve would look like. The reason this is suggested is that many times there is useful project specfic functionality which can be made in a generic way which will benefit both the library and the developers who use it.

### API Support & Roadmap

#### API Supported Endpoints

The following end-points should have full support via the AirTable Client Library. Each end-point specifies the permission level required to use the end-point.

##### Bases

- List Bases - Requires: `schema.bases:read`
- List Schemas - Requires: `schema.bases:read`
- ~~Create Base - Requires: `	schema.bases:write`~~

##### Tables

- Update Table - Requires: `schema.bases:write`
- ~~Create Table - Requires: `schema.bases:write`~~

##### Comments

- ~~List Comments - Requires: `data.recordComments:read`~~
- ~~Update Comments - Requires: `data.recordComments:write`~~
- ~~Create Comments - Requires: `data.recordComments:write`~~
- ~~Destroy Comments - Requires: `data.recordComments:write`~~

##### Fields

- ~~Update Field - Requires: `schema.bases:write`~~
- ~~Create Field - Requires: `schema.bases:write`~~

##### Records

- ~~List Records - Requires: `data.records:read`~~
- ~~Get Record - Requires: `data.records:read`~~
- ~~Update Record - Requires: `data.records:write`~~
- ~~Update Records - Requires: `data.records:write`~~
- ~~Create Records - Requires: `data.records:write`~~
- ~~Delete Records - Requires: `data.records:write`~~
- ~~Delete Record - Requires: `data.records:write`~~
- ~~Sync CSV Data - Requires: `data.records:write`, `schema.bases:write`~~
- ~~Upload Attachement - Requires: `data.records:write`~~

#### API Non-supported Endpoints

All of the following end-points aren't currently supported by the client. Webhook management might be added if there is enough requests and Enterprise end-points could be added if I (Stuart) ever gets access to an Enterprise key to perform some testing.

##### Webhooks

- List Webhooks - Requires: `webhook:manage`
- List Webhook Payloads - Requires: [Webhook Authorization](https://airtable.com/developers/web/api/webhooks-overview#authorization)
- Create a Webhook - Requires: Requires: [Webhook Authorization](https://airtable.com/developers/web/api/webhooks-overview#authorization)
- Destory a Webhook - Requires: `webhook:manage`

##### Enterprise

- Views
- Permissions
- Org Management
  - Workspaces
  - Enterprises
  - Users
  - User Groups
  - Audit Logs
  - Compliance
  - Extensions
  - SCIM

### Class Structure

Below is the classes which are exposed by the AirTable module. Each of these should be a direct representation of a AirTable Model, such as the [Table Model](https://airtable.com/developers/web/api/model/table-model) although some liberty has been taken in places to make things consistent within the library.

#### Collections

- AirTable::Collections::Bases
- AirTable::Collections::Fields
- AirTable::Collections::Records
- AirTable::Collections::Tables
- AirTable::Collections::Views

## Licence

See [Licence](./LICENSE)