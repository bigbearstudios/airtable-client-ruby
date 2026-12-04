# Adapters

require 'air_table/adapters/adapter' # Base class
require 'air_table/adapters/net_http'

# Constants
require 'air_table/constants/colors'
require 'air_table/constants/end_points'
require 'air_table/constants/icons'
require 'air_table/constants/permissions'
require 'air_table/constants/status_codes'
require 'air_table/constants/timezones'

# Errors
require 'air_table/errors/all'

# Internal

require 'air_table/internal/utilities'
require 'air_table/internal/validators'

# Models

require 'air_table/models/model' # Base class
require 'air_table/models/base'
require 'air_table/models/record'
require 'air_table/models/table'
require 'air_table/models/view'

require 'air_table/models/fields/field' # Base class
require 'air_table/models/fields/auto_number'
require 'air_table/models/fields/barcode'
require 'air_table/models/fields/checkbox'
require 'air_table/models/fields/created_time'
require 'air_table/models/fields/currency'
require 'air_table/models/fields/date_time'
require 'air_table/models/fields/date'
require 'air_table/models/fields/duration'
require 'air_table/models/fields/email'
require 'air_table/models/fields/formula'
require 'air_table/models/fields/last_modified_by'
require 'air_table/models/fields/multi_line_text'
require 'air_table/models/fields/multiple_attachments'
require 'air_table/models/fields/multiple_collaborators'
require 'air_table/models/fields/multiple_record_links'
require 'air_table/models/fields/multiple_selects'
require 'air_table/models/fields/number'
require 'air_table/models/fields/percent'
require 'air_table/models/fields/phone_number'
require 'air_table/models/fields/rating'
require 'air_table/models/fields/rich_text'
require 'air_table/models/fields/single_collaborator'
require 'air_table/models/fields/single_line_text'
require 'air_table/models/fields/single_select'
require 'air_table/models/fields/url'

# Attributes

require 'air_table/models/attributes/attachment'
require 'air_table/models/attributes/user'

# Options

require 'air_table/options/checkbox_icon'
require 'air_table/options/choice'
require 'air_table/options/date_format'
require 'air_table/options/duration_format'
require 'air_table/options/formula_result'
require 'air_table/options/rating'
require 'air_table/options/time_format'

# Builders

require 'air_table/builders/builder'
require 'air_table/builders/base'
require 'air_table/builders/table'
require 'air_table/builders/field'
require 'air_table/builders/view'

# Collections
require 'air_table/collections/collection' # Base class
require 'air_table/collections/bases'
require 'air_table/collections/comments'
require 'air_table/collections/fields'
require 'air_table/collections/records'
require 'air_table/collections/tables'
require 'air_table/collections/views'

require 'air_table/client'

module AirTable
  class << self
    attr_accessor :api_key
    
    def configure(&block)
      yield(self) unless block.nil?
    end
  end
end