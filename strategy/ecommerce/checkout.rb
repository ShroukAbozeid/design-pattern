# frozen_string_literal: true

module Strategy
  module Ecommerce
    # represent client using the interface of payment strategy
    # the checkout is composed of a payment strategy
    class Checkout
      attr_accessor :payment_strategy

      def initialize(payment_strategy:, products:)
        @payment_strategy = payment_strategy
        @products = products
      end

      def perform
        total_price = calculate_pricing
        puts "Total price: $#{total_price}"
        process_payment(total_price)
      end

      def process_payment(amount)
        @payment_strategy.process_payment(amount)
      end

      def calculate_pricing
        total = 0
        @products.each do |product|
          total += product.calculate_discounted_price
        end
        total
      end
    end
  end
end
