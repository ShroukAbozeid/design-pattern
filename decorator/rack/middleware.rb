# frozen_string_literal: true

module Decorator
  module Rack
    # Decorator, no need to inherit from base component because of duck typing in rails
    class Middleware
      def initialize(app)
        @app = app
      end

      def call(env)
        @app.call(env)
      end
    end
  end
end
