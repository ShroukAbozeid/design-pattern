# frozen_string_literal: true

module Factory
  module FactoryMethod
    # client that uses factory method to create users
    class RegisterHandler
      def create_user(user_args)
        raise NotImplementedError
      end

      def register(params)
        user = create_user(params)
        "Hello #{user.name}"
      end
    end
  end
end
