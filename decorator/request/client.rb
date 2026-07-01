# frozen_string_literal: true

module Decorator
  module Request
    # Base class for HTTP clients
    class Client
      def get(path)
        raise NotImplementedError, 'Subclasses must implement the get method'
      end
    end
  end
end
