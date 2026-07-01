# frozen_string_literal: true

require_relative 'client'

module Decorator
  module Request
    # concrete component that represents an HTTP client
    class HttpClient < Client
      def get(path)
        puts "Making HTTP GET request to #{path}..."
        # Simulate a successful response
        { status: 200, body: "Response from #{path}" }
      end
    end
  end
end
