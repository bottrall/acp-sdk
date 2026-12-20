# frozen_string_literal: true

class ACP::Types::Unstable::CursorAnchor::ToolCall
  # @dynamic tool_call_id
  attr_reader :tool_call_id #: String

  # @dynamic position
  attr_reader :position #: String

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs tool_call_id: String
  # @rbs position: String
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(tool_call_id:, position:, meta: nil)
    @tool_call_id = tool_call_id
    @position = position
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::CursorAnchor::ToolCall
  def self.from_h(hash)
    new(
      tool_call_id: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'toolCallId'), 'toolCallId'),
      position: ACP::Types::Check.key(hash, 'position'),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'type' => 'tool_call', 'toolCallId' => tool_call_id, 'position' => position, '_meta' => meta }.compact
  end
end
