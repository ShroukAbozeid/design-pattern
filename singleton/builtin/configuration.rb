require 'singleton'

module Singleton
  module Builtin
    class Configuration
      include Singleton

      def initialize
        puts 'Creating configuration...'
      end
    end
  end
end
