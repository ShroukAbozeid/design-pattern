# frozen_string_literal: true

module Factory
  class Guest
    attr_reader :name

    def self.create(attrs = {})
      new(attrs)
    end

    def initialize(attrs = {})
      @name = attrs[:name]
      @country = attrs[:country]
    end
  end
end
