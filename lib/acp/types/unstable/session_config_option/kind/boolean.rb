# frozen_string_literal: true

class ACP::Types::Unstable::SessionConfigOption::Kind::Boolean
  # @dynamic current_value
  attr_reader :current_value #: bool

  # @rbs current_value: bool
  # @rbs return: void
  def initialize(current_value:)
    @current_value = current_value
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::SessionConfigOption::Kind::Boolean
  def self.from_h(hash)
    new(current_value: ACP::Types::Check.boolean(ACP::Types::Check.key(hash, 'currentValue'), 'currentValue'))
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'type' => 'boolean', 'currentValue' => current_value }
  end
end
