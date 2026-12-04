# frozen_string_literal: true

module AirTable
  module Constants
    ##
    # The permissions avalible across AirTable
    module StatusCodes
      OK = 200

      BAD_REQUEST = 400
      UNAUTHORIZED = 401
      PAYMENT_REQUIRED = 402
      FORBIDDEN = 403
      NOT_FOUND = 404
      REQUEST_ENTITY_TO_LARGE = 413
      INVALID_REQUEST = 422
      TOO_MANY_REQUESTS = 429

      INTERNAL_SERVER_ERROR = 500
      BAD_GATEWAY = 502
      SERVICE_UNAVAILABLE = 503
    end
  end
end