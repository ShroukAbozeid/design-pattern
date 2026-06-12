# frozen_string_literal: true

require_relative 'user'
require_relative 'product'
require_relative 'checkout'
require_relative 'payment/paypal_strategy'
require_relative 'payment/visa_strategy'
require_relative 'payment/bank_transfer_strategy'
require_relative 'pricing/discount_calculator'
require_relative 'pricing/premium_calculator'
require_relative 'pricing/gold_calculator'
require_relative 'pricing/regular_calculator'

module Strategy
  module Ecommerce
    class Main
      def call
        puts 'Maria, a premium user with paypal checkout'
        maria = User.new(name: 'Maria Doe', membership_type: :premium)
        discount_strategy = discount_strategy(maria.membership_type)
        products = [
          Product.new(name: 'Laptop', price: 1000, discount_strategy: discount_strategy),
          Product.new(name: 'Tablet', price: 500, discount_strategy: discount_strategy),
          Product.new(name: 'Mobile', price: 200, discount_strategy: discount_strategy)
        ]

        checkout = Checkout.new(payment_strategy: Strategy::Ecommerce::Payment::PaypalStrategy.new, products: products)
        checkout.perform

        puts 'John, a gold user with visa checkout'
        john = User.new(name: 'John Doe', membership_type: :gold)
        discount_strategy = discount_strategy(john.membership_type)
        products = [
          Product.new(name: 'Laptop', price: 1000, discount_strategy: discount_strategy),
          Product.new(name: 'Tablet', price: 500, discount_strategy: discount_strategy),
          Product.new(name: 'Mobile', price: 200, discount_strategy: discount_strategy)
        ]
        checkout = Checkout.new(payment_strategy: Strategy::Ecommerce::Payment::VisaStrategy.new, products: products)
        checkout.perform

        puts 'Ali, a regular user with bank transfer'
        ali = User.new(name: 'Ali Doe', membership_type: :regular)
        discount_strategy = discount_strategy(ali.membership_type)
        products = [
          Product.new(name: 'Laptop', price: 1000, discount_strategy: discount_strategy),
          Product.new(name: 'Tablet', price: 500, discount_strategy: discount_strategy),
          Product.new(name: 'Mobile', price: 200, discount_strategy: discount_strategy)
        ]
        checkout = Checkout.new(payment_strategy: Strategy::Ecommerce::Payment::BankTransferStrategy.new,
                                products: products)
        checkout.perform
      end

      def discount_strategy(membership_type)
        Strategy::Ecommerce::Pricing.const_get("#{membership_type.capitalize}Calculator").new
      end
    end
  end
end

Strategy::Ecommerce::Main.new.call
