# frozen_string_literal: true

require_relative 'configuration'
module Singleton
  module Builtin
    class Main
      def call
        config1 = Configuration.instance
        config2 = Configuration.instance

        puts "Are both configuration instances the same? #{config1.equal?(config2)}"
      end
    end
  end
end

Singleton::Builtin::Main.new.call
