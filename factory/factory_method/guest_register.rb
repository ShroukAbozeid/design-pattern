# frozen_string_literal: true

require_relative '../guest'
require_relative 'register_handler'

module Factory
  module FactoryMethod
    class GuestRegister < RegisterHandler
      def create_user(user_args)
        Guest.create(name: user_args[:name], country: user_args[:country])
      end
    end
  end
end
