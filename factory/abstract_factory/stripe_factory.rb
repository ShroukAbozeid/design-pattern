# frozen_string_literal: true

require_relative 'payment_provider_factory'
require_relative 'stripe_payment'
require_relative 'stripe_refund'
require_relative 'stripe_customer'

module Factory
  module AbstractFactory
    class StripeFactory < PaymentProviderFactory
      def create_payment
        StripePayment.new
      end

      def create_refund
        StripeRefund.new
      end

      def create_customer
        StripeCustomer.new
      end
    end
  end
end
