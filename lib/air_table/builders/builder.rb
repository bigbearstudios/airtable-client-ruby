module AirTable
  module Builders
    class Builder
      def initialize(client: nil, owner: nil)

        ##
        # The client responsible for the builder
        @client = client

        ##
        # 
        @owner = owner
      end
    end
  end
end