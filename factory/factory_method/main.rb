# frozen_string_literal: true

require_relative 'admin_register'
require_relative 'customer_register'
require_relative 'guest_register'

module Factory
  module FactoryMethod
    class Main
      def call
        puts AdminRegister.new.register(
          name: 'Hady fathi', email: 'hady@doe', password: '123456'
        )

        puts CustomerRegister.new.register(
          name: 'Ola Roshdy', email: 'ola@doe', password: '123456'
        )

        puts GuestRegister.new.register(
          name: 'Ahmed Ali', country: 'Egypt'
        )
      end
    end
  end
end

Factory::FactoryMethod::Main.new.call
