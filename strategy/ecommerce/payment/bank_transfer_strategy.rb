# frozen_string_literal: true

require_relative 'payment_strategy'

module Strategy
  module Ecommerce
    module Payment
      class BankTransferStrategy < PaymentStrategy
        def process_payment(amount)
          puts "Processing bank transfer payment of $#{amount}"
        end
      end
    end
  end
end
