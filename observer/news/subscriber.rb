# frozen_string_literal: true

module Observer
  module News
    # Represents the observer interface in observer pattern
    class Subscriber
      def notify(author)
        raise NotImplementedError, 'You must implement the notify method'
      end
    end
  end
end
