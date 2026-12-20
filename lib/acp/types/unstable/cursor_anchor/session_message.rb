# frozen_string_literal: true

class ACP::Types::Unstable::CursorAnchor::SessionMessage
  # @dynamic message_id
  attr_reader :message_id #: String

  # @dynamic position
  attr_reader :position #: String

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs message_id: String
  # @rbs position: String
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(message_id:, position:, meta: nil)
    @message_id = message_id
    @position = position
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::CursorAnchor::SessionMessage
  def self.from_h(hash)
    new(
      message_id: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'messageId'), 'messageId'),
      position: ACP::Types::Check.key(hash, 'position'),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'type' => 'session_message', 'messageId' => message_id, 'position' => position, '_meta' => meta }.compact
  end
end
