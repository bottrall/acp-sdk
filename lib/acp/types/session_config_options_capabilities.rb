# frozen_string_literal: true

class ACP::Types::SessionConfigOptionsCapabilities
  # @dynamic boolean
  attr_reader :boolean #: ACP::Types::BooleanConfigOptionCapabilities?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs boolean: ACP::Types::BooleanConfigOptionCapabilities?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(boolean: nil, meta: nil)
    @boolean = boolean
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::SessionConfigOptionsCapabilities
  def self.from_h(hash)
    new(
      boolean: ACP::Types::Check.object(
        hash['boolean'],
        'boolean',
        ACP::Types::BooleanConfigOptionCapabilities,
        allow_nil: true
      ),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'boolean' => boolean&.to_h, '_meta' => meta }.compact
  end
end
