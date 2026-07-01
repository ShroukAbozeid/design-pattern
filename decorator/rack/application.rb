# frozen_string_literal: true

module Decorator
  module Rack
    # Conceret Component, no need for base component
    class Application
      def call(_env)
        [200, {}, ['OK']]
      end
    end
  end
end
