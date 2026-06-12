# frozen_string_literal: true

require_relative 'payment_strategy'

module Strategy
  module Ecommerce
    module Payment
      class PaypalStrategy < PaymentStrategy
        def process_payment(amount)
          puts "Processing paypal payment of $#{amount}"
        end
      end
    end
  end
end