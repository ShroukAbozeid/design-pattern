# frozen_string_literal: true

module Observer
  module News
    # Represents the Subject interface in observer pattern
    class Publisher
      def subscribe(subscriber)
        raise NotImplementedError, 'You must implement the add_subscriber method'
      end

      def unsubscribe(subscriber)
        raise NotImplementedError, 'You must implement the remove_subscriber method'
      end

      def notify_subscribers
        raise NotImplementedError, 'You must implement the notify_subscribers method'
      end
    end
  end
end
