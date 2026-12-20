# frozen_string_literal: true

class ACP::Types::Unstable::SessionUpdate::SessionMessageChunk
  # @dynamic message_id
  attr_reader :message_id #: String

  # @dynamic content
  attr_reader :content #: ACP::Types::ContentBlock::t

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs message_id: String
  # @rbs content: ACP::Types::ContentBlock::t
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(message_id:, content:, meta: nil)
    @message_id = message_id
    @content = content
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::SessionUpdate::SessionMessageChunk
  def self.from_h(hash)
    new(
      message_id: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'messageId'), 'messageId'),
      content: ACP::Types::Check.object(ACP::Types::Check.key(hash, 'content'), 'content', ACP::Types::ContentBlock),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    {
      'sessionUpdate' => 'session_message_chunk',
      'messageId' => message_id,
      'content' => content.to_h,
      '_meta' => meta
    }.compact
  end
end
