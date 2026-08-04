# frozen_string_literal: true

require_relative '../admin'
require_relative 'register_handler'

module Factory
  module FactoryMethod
    class AdminRegister < RegisterHandler
      def create_user(user_args)
        Admin.create(name: user_args[:name], email: user_args[:email], password: user_args[:password])
      end
    end
  end
end
