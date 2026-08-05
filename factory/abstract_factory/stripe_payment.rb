# frozen_string_literal: true

module Factory
  module AbstractFactory
    class StripePayment
      def process(amount)
        puts "Charging $#{amount} using Stripe payment gateway."
      end
    end
  end
end
