# frozen_string_literal: true

module Strategy
  module Ecommerce
    class User
      attr_reader :name, :membership_type

      def initialize(name:, membership_type:)
        @name = name
        @membership_type = membership_type
      end
    end
  end
end
