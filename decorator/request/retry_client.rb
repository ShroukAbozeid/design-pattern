# frozen_string_literal: true

require_relative 'client_decorator'

module Decorator
  module Request
    # concrete decorator that adds retry logic to the HTTP client
    class RetryClient < ClientDecorator
      def get(path)
        @options[:retries] ||= 1
        @options[:retries].times do |attempt|
          puts "Making HTTP GET request to #{path} (Attempt #{attempt + 1}/#{@options[:retries]})..."
          return @client.get(path)
        rescue StandardError => e
          puts "Request failed with error: #{e.message}. Retrying... (Attempt #{attempt + 1}/#{@options[:retries]})"
          raise if attempt + 1 == @options[:retries]
        end
      end
    end
  end
end
