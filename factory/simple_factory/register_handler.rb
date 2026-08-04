# frozen_string_literal: true

require_relative 'user_factory'

module Factory
  module SimpleFactory
    # client that uses simple factory to create users
    class RegisterHandler
      def create_user(params)
        UserFactory.create_user(params[:type], params[:user])
      end

      def register(params)
        user = create_user(params)
        "Hello #{params[:type].capitalize} #{user.name}"
      end
    end
  end
end
