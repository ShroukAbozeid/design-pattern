# frozen_string_literal: true

module Factory
  module AbstractFactory
    class PayPalRefund
      def process(transaction_id)
        puts "Refunding #{transaction_id} through PayPal"
      end
    end
  end
end
