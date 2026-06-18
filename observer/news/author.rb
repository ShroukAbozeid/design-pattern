# frozen_string_literal: true

require_relative 'publisher'

module Observer
  module News
    # a class implmenting the subject interface to publish/send/push it's updats to observers
    class Author < Publisher
      attr_reader :name

      def initialize(name:)
        @name = name
        @subscribers = []
        @articles = []
      end

      def subscribe(subscriber)
        @subscribers << subscriber
      end

      def unsubscribe(subscriber)
        @subscribers.delete(subscriber)
      end

      def notify_subscribers
        @subscribers.each { |subscriber| subscriber.notify(self) }
      end

      def publish(title:, content:)
        @articles << { title: title, content: content }
        notify_subscribers
      end

      # methods for subscribers to pull only data they need
      def latest_article_title
        @articles.last[:title]
      end

      def latest_article_content
        @articles.last[:content]
      end
    end
  end
end
