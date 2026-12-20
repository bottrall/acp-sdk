# frozen_string_literal: true

class ACP::Types::SubagentSessionCapabilities
  # @dynamic cancel
  attr_reader :cancel #: ACP::Types::SessionCancelCapabilities?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs cancel: ACP::Types::SessionCancelCapabilities?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(cancel: nil, meta: nil)
    @cancel = cancel
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::SubagentSessionCapabilities
  def self.from_h(hash)
    new(
      cancel: ACP::Types::Check.object(
        hash['cancel'],
        'cancel',
        ACP::Types::SessionCancelCapabilities,
        allow_nil: true
      ),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'cancel' => cancel&.to_h, '_meta' => meta }.compact
  end
end
