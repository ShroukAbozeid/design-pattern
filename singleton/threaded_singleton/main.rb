# frozen_string_literal: true

require_relative 'database'

module Singleton
  module ThreadedSingleton
    class Main
      def call
        process1 = Thread.new do
          db1 = Database.instance('connection string 1')
          puts "Database connection: #{db1.connection}"
        end
        process2 = Thread.new do
          db2 = Database.instance('different connection string 2')
          puts "Database connection: #{db2.connection}"
        end
        process1.join
        process2.join
      end
    end
  end
end

Singleton::ThreadedSingleton::Main.new.call
