# frozen_string_literal: true

module Factory
  module AbstractFactory
    class StripeCustomer
      def create(name)
        puts "Creating Stripe customer: #{name}"
      end
    end
  end
end
