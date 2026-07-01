# frozen_string_literal: true

require_relative 'client_decorator'

module Decorator
  module Request
    # concrete decorator that adds logging to the HTTP client
    class LoggingClient < ClientDecorator
      def get(path)
        puts "Making HTTP GET request to #{path}..."
        response = @client.get(path)
        puts "Received response from #{path}"
        response
      end
    end
  end
end
