# frozen_string_literal: true

require_relative 'substack'
require_relative 'reader'
require_relative 'author'

module Observer
  module News
    class Main
      def call
        author = Author.new(name: 'John Doe')
        substack = Substack.new
        reader = Reader.new(name: 'Maria Doe')
        another_reader = Reader.new(name: 'Alex Doe')

        author.subscribe(substack)
        author.subscribe(reader)
        author.subscribe(another_reader)

        author.publish(title: 'First Article', content: 'This is the first article')
        author.unsubscribe(reader)
        author.publish(title: 'another Article', content: 'This is the second article')
      end
    end
  end
end

Observer::News::Main.new.call
