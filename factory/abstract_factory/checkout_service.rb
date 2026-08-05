# frozen_string_literal: true

module Factory
  module AbstractFactory
    class CheckoutService
      def initialize(factory)
        @factory = factory
      end

      def checkout(customer_name, amount)
        customer = @factory.create_customer
        payment = @factory.create_payment

        customer.create(customer_name)
        payment.process(amount)
      end

      def refund(transaction_id)
        refund = @factory.create_refund
        refund.process(transaction_id)
      end
    end
  end
end
