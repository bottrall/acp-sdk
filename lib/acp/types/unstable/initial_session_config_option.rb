# frozen_string_literal: true

class ACP::Types::Unstable::InitialSessionConfigOption
  # @dynamic config_id
  attr_reader :config_id #: String

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @dynamic value
  attr_reader :value #: ACP::Types::Unstable::InitialSessionConfigOption::Value::t

  # @rbs config_id: String
  # @rbs meta: Hash[String, untyped]?
  # @rbs value: ACP::Types::Unstable::InitialSessionConfigOption::Value::t
  # @rbs return: void
  def initialize(config_id:, value:, meta: nil)
    @config_id = config_id
    @meta = meta
    @value = value
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::InitialSessionConfigOption
  def self.from_h(hash)
    new(
      config_id: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'configId'), 'configId'),
      meta: hash['_meta'],
      value: ACP::Types::Unstable::InitialSessionConfigOption::Value.from_h(hash)
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'configId' => config_id, '_meta' => meta }.compact.merge(value.to_h)
  end
end
