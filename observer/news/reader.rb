# frozen_string_literal: true

require_relative 'subscriber'

module Observer
  module News
    # a class that implements the observer interface to receive and process updates
    class Reader < Subscriber
      attr_reader :name

      def initialize(name:)
        @name = name
      end

      def notify(author)
        puts "Reader #{name} : #{author.name} has published a new article with title #{author.latest_article_title}"
      end
    end
  end
end
