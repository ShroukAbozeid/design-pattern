# frozen_string_literal: true

require_relative 'middleware'

module Decorator
  module Rack
    # concrete decorator that adds logging logic to the request processing
    class LoggingMiddleware < Middleware
      def call(env)
        # this decorator adds logic before and after main method call
        puts "Request: #{env['REQUEST_METHOD']} #{env['PATH_INFO']}"
        response = @app.call(env)
        puts "Response: #{env['REQUEST_METHOD']} #{env['PATH_INFO']} completed"
        response
      end
    end
  end
end
