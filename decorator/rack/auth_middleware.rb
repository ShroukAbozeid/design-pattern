# frozen_string_literal: true

require_relative 'middleware'

module Decorator
  module Rack
    # concrete decorator that adds authentication logic to the request processing
    class AuthMiddleware < Middleware
      def call(env)
        # this decorator adds logic before main method call, and block further calls if not authorized
        if env['HTTP_AUTHORIZATION'] == 'Bearer secret_token'
          @app.call(env)
        else
          [401, {}, ['Unauthorized']]
        end
      end
    end
  end
end
