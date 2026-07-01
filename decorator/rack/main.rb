# frozen_string_literal: true

require_relative 'application'
require_relative 'auth_middleware'
require_relative 'timing_middleware'
require_relative 'logging_middleware'

module Decorator
  module Rack
    class Main
      def call
        app = Application.new
        app = AuthMiddleware.new(app)
        app = TimingMiddleware.new(app)
        app = LoggingMiddleware.new(app)
        env = { 'REQUEST_METHOD' => 'GET', 'PATH_INFO' => '/articles', 'HTTP_AUTHORIZATION' => 'Bearer secret_token' }
        puts app.call(env)
      end
    end
  end
end

Decorator::Rack::Main.new.call
