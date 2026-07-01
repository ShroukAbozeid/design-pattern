# frozen_string_literal: true

require_relative 'client'

module Decorator
  module Request
    class ClientDecorator < Client
      def initialize(client, options = {})
        @client = client
        @options = options
      end

      def get(path)
        @client.get(path)
      end
    end
  end
end
