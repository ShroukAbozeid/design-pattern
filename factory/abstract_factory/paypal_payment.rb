# frozen_string_literal: true

module Factory
  module AbstractFactory
    class PayPalPayment
      def process(amount)
        puts "Charging $#{amount} with PayPal"
      end
    end
  end
end
