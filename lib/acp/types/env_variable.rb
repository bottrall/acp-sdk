# frozen_string_literal: true

class ACP::Types::EnvVariable
  # @dynamic name
  attr_reader :name #: String

  # @dynamic value
  attr_reader :value #: String

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs name: String
  # @rbs value: String
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(name:, value:, meta: nil)
    @name = name
    @value = value
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::EnvVariable
  def self.from_h(hash)
    new(
      name: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'name'), 'name'),
      value: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'value'), 'value'),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'name' => name, 'value' => value, '_meta' => meta }.compact
  end
end
