# frozen_string_literal: true

module Strategy
  module Ecommerce
    module Pricing
      # represent interface (abstract class) for payment strategy
      class DiscountCalculator
        def calculate(amount)
          raise NotImplementedError, 'You must implement the calculate method'
        end
      end
    end
  end
end
