# frozen_string_literal: true

module Factory
  module AbstractFactory
    class PaymentProviderFactory
      def create_payment
        raise NotImplementedError
      end

      def create_refund
        raise NotImplementedError
      end

      def create_customer
        raise NotImplementedError
      end
    end
  end
end
