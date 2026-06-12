# frozen_string_literal: true

module Strategy
  module Ecommerce
    module Payment
      # represent interface (abstract class) for payment strategy
      class PaymentStrategy
        def process_payment(amount)
          raise NotImplementedError, 'You must implement the process_payment method'
        end
      end
    end
  end
end
