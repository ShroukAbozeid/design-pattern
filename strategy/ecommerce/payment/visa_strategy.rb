# frozen_string_literal: true

require_relative 'payment_strategy'

module Strategy
  module Ecommerce
    module Payment
      class VisaStrategy < PaymentStrategy
        def process_payment(amount)
          puts "Processing visa payment of $#{amount}"
        end
      end
    end
  end
end
