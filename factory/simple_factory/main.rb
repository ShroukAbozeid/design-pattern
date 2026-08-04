# frozen_string_literal: true

require_relative 'register_handler'

module Factory
  module SimpleFactory
    class Main
      def call
        puts RegisterHandler.new.register(
          type: 'admin',
          user: { name: 'Hady fathi', email: 'hady@doe', password: '123456' }
        )

        puts RegisterHandler.new.register(
          type: 'customer',
          user: { name: 'Ola Roshdy', email: 'ola@doe', password: '123456' }
        )

        puts RegisterHandler.new.register(
          type: 'guest',
          user: { name: 'Ahmed Ali', country: 'Egypt' }
        )
      end
    end
  end
end

Factory::SimpleFactory::Main.new.call
