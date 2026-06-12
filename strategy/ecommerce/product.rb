# frozen_string_literal: true

module Strategy
  module Ecommerce
    class Product
      attr_accessor :name, :price

      def initialize(name:, price:, discount_strategy:)
        @name = name
        @price = price
        @discount_strategy = discount_strategy
      end

      def calculate_discounted_price
        price - @discount_strategy.calculate(price)
      end
    end
  end
end
