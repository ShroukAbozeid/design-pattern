# frozen_string_literal: true

require_relative 'subscriber'
module Observer
  module News
    # another subscriber to receive updates
    class Substack < Subscriber
      def notify(author)
        puts "Substack: #{author.name} has published a new article #{author.latest_article_title}: #{author.latest_article_content}"
      end
    end
  end
end
