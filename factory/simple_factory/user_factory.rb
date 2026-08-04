# frozen_string_literal: true

require_relative '../admin'
require_relative '../customer'
require_relative '../guest'

module Factory
  module SimpleFactory
    # a simple factory that creates different types of users based on the provided type
    class UserFactory
      def self.create_user(type, user_args)
        case type
        when 'admin'
          Admin.create(name: user_args[:name], email: user_args[:email], password: user_args[:password])
        when 'customer'
          Customer.create(name: user_args[:name], email: user_args[:email], password: user_args[:password])
        when 'guest'
          Guest.create(name: user_args[:name], country: user_args[:country])
        else
          raise 'INVALID_TYPE'
        end
      end
    end
  end
end
