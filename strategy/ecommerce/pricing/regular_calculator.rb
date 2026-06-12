# frozen_string_literal: true

require_relative 'discount_calculator'

module Strategy
  module Ecommerce
    module Pricing
      class RegularCalculator < DiscountCalculator
        def calculate(amount)
          amount * 0.1
        end
      end
    end
  end
end
