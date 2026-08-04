# frozen_string_literal: true

require_relative '../customer'
require_relative 'register_handler'

module Factory
  module FactoryMethod
    class CustomerRegister < RegisterHandler
      def create_user(user_args)
        Customer.create(name: user_args[:name], email: user_args[:email], password: user_args[:password])
      end
    end
  end
end
