# frozen_string_literal: true

class ACP::Types::Unstable::SessionUpdate::CursorUpdate
  # @dynamic cursor_id
  attr_reader :cursor_id #: String

  # @dynamic capabilities
  attr_reader :capabilities #: ACP::Types::Unstable::CursorCapabilities?

  # @dynamic anchor
  attr_reader :anchor #: ACP::Types::Unstable::CursorAnchor::t?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs cursor_id: String
  # @rbs capabilities: ACP::Types::Unstable::CursorCapabilities?
  # @rbs anchor: ACP::Types::Unstable::CursorAnchor::t?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(cursor_id:, capabilities: nil, anchor: nil, meta: nil)
    @cursor_id = cursor_id
    @capabilities = capabilities
    @anchor = anchor
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::SessionUpdate::CursorUpdate
  def self.from_h(hash)
    new(
      cursor_id: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'cursorId'), 'cursorId'),
      capabilities: ACP::Types::Check.object(
        hash['capabilities'],
        'capabilities',
        ACP::Types::Unstable::CursorCapabilities,
        allow_nil: true
      ),
      anchor: ACP::Types::Check.object(hash['anchor'], 'anchor', ACP::Types::Unstable::CursorAnchor, allow_nil: true),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    {
      'sessionUpdate' => 'cursor_update',
      'cursorId' => cursor_id,
      'capabilities' => capabilities&.to_h,
      'anchor' => anchor&.to_h,
      '_meta' => meta
    }.compact
  end
end
