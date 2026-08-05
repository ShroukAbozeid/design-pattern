# frozen_string_literal: true

module Factory
  module AbstractFactory
    class PayPalCustomer
      def create(name)
        puts "Creating PayPal customer: #{name}"
      end
    end
  end
end
