# frozen_string_literal: true

require_relative 'discount_calculator'

module Strategy
  module Ecommerce
    module Pricing
      class PremiumCalculator < DiscountCalculator
        def calculate(amount)
          amount * 0.7
        end
      end
    end
  end
end
