# frozen_string_literal: true

require_relative 'discount_calculator'

module Strategy
  module Ecommerce
    module Pricing
      class GoldCalculator < DiscountCalculator
        def calculate(amount)
          amount * 0.5
        end
      end
    end
  end
end
