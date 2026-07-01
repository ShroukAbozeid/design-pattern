# frozen_string_literal: true

require_relative 'http_client'
require_relative 'logging_client'
require_relative 'retry_client'

module Decorator
  module Request
    class Main
      def call
        http_client = HttpClient.new
        puts 'Making a request using the base HTTP client:'
        response = http_client.get('/api/data')
        puts "Response: #{response[:body]}"

        client_with_logging = LoggingClient.new(http_client)
        puts "\nMaking a request using the logging decorator:"
        response = client_with_logging.get('/api/data')
        puts "Response: #{response[:body]}"

        client_with_retry = RetryClient.new(http_client, retries: 3)
        puts "\nMaking a request using the retry decorator:"
        begin
          response = client_with_retry.get('/api/data')
          puts "Response: #{response[:body]}"
        rescue StandardError => e
          puts "Request failed after retries: #{e.message}"
        end
      end
    end
  end
end

Decorator::Request::Main.new.call
