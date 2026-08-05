# frozen_string_literal: true

require_relative 'payment_provider_factory'
require_relative 'paypal_payment'
require_relative 'paypal_refund'
require_relative 'paypal_customer'

module Factory
  module AbstractFactory
    class PayPalFactory < PaymentProviderFactory
      def create_payment
        PayPalPayment.new
      end

      def create_refund
        PayPalRefund.new
      end

      def create_customer
        PayPalCustomer.new
      end
    end
  end
end
