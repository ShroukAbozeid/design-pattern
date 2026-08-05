# frozen_string_literal: true

module Factory
  module AbstractFactory
    class StripeRefund
      def process(transaction_id)
        puts "Refunding #{transaction_id} through Stripe"
      end
    end
  end
end
