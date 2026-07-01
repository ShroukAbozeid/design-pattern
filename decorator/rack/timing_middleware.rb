# frozen_string_literal: true

require_relative 'middleware'

module Decorator
  module Rack
    # concrete decorator that adds timing logic to the request processing
    class TimingMiddleware < Middleware
      def call(env)
        # this decorator adds timing logic after main method call
        start_time = Time.now
        response = @app.call(env)
        elapsed = ((Time.now - start_time) * 1000).round(2)
        puts "[TIMING] Request took #{elapsed}ms"
        response
      end
    end
  end
end

