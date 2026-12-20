# frozen_string_literal: true

class ACP::Types::Unstable::InitialSessionConfigOption::Value::ValueId
  # @dynamic value
  attr_reader :value #: String

  # @rbs value: String
  # @rbs return: void
  def initialize(value:)
    @value = value
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::InitialSessionConfigOption::Value::ValueId
  def self.from_h(hash)
    new(value: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'value'), 'value'))
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'value' => value }
  end
end
