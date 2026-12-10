# frozen_string_literal: true

require_relative 'logger'

module Singleton
  module SimpleSingleton
    class Main
      def call
        logger = Logger.instance
        logger.log('This is a log message.')
        logger.log('Another log message.')

        maybe_another_logger = Logger.instance
        maybe_another_logger.log('Yet another log message.')
        if logger.equal?(maybe_another_logger)
          logger.log('Both logger instances are the same.')
        else
          logger.log('Logger instances are different.')
        end
      end
    end
  end
end

Singleton::SimpleSingleton::Main.new.call
