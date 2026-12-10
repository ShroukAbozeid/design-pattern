# frozen_string_literal: true

module Singleton
  module ThreadedSingleton
    class Database
      attr_reader :connection

      @instance_mutex = Mutex.new

      private_class_method :new

      def initialize(connection)
        @connection = connection
      end

      def self.instance(connection_string)
        return @instance if defined?(@instance)

        @instance_mutex.synchronize do
          @instance ||= new(connection_string)
        end

        @instance
      end

      def query(sql)
        puts "Executing query: #{sql}"
        # Simulate query execution
        "Result of '#{sql}'"
      end
    end
  end
end
