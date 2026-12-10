# frozen_string_literal: true

module Singleton
  module SimpleSingleton
    class Logger
      @instance = new
      private_class_method :new

      class << self
        attr_reader :instance
      end

      def log(message)
        puts "[#{Time.now}] #{message}"
      end
    end
  end
end
