# frozen_string_literal: true

require_relative 'checkout_service'
require_relative 'stripe_factory'
require_relative 'paypal_factory'

module Factory
  module AbstractFactory
    class Main
      def call
        factory = StripeFactory.new
        checkout = CheckoutService.new(factory)

        checkout.checkout('Alice', 100)
        checkout.refund('txn_123')

        factory = PayPalFactory.new
        checkout = CheckoutService.new(factory)
        checkout.checkout('John', 100)
        checkout.refund('txn_157')
      end
    end
  end
end

Factory::AbstractFactory::Main.new.call
