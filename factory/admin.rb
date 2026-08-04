# frozen_string_literal: true
module Factory
class Admin
  attr_reader :name

  def self.create(attrs = {})
    new(attrs)
  end

  def initialize(attrs = {})
    @name = attrs[:name]
    @email = attrs[:email]
    @password = attrs[:password]
  end
end
end
