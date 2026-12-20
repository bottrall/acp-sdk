# frozen_string_literal: true

module ACP::Types::Unstable::CursorAnchor
  # @rbs!
  #   type t = ACP::Types::Unstable::CursorAnchor::UserMessage
  #          | ACP::Types::Unstable::CursorAnchor::AgentMessage
  #          | ACP::Types::Unstable::CursorAnchor::AgentThought
  #          | ACP::Types::Unstable::CursorAnchor::SessionMessage
  #          | ACP::Types::Unstable::CursorAnchor::ToolCall
  #          | ACP::Types::Unstable::CursorAnchor::Compaction
  #          | Hash[String, untyped]

  # @rbs hash: Hash[String, untyped]
  # @rbs return: t
  def self.from_h(hash)
    case hash['type']
    when 'user_message' then ACP::Types::Unstable::CursorAnchor::UserMessage.from_h(hash)
    when 'agent_message' then ACP::Types::Unstable::CursorAnchor::AgentMessage.from_h(hash)
    when 'agent_thought' then ACP::Types::Unstable::CursorAnchor::AgentThought.from_h(hash)
    when 'session_message' then ACP::Types::Unstable::CursorAnchor::SessionMessage.from_h(hash)
    when 'tool_call' then ACP::Types::Unstable::CursorAnchor::ToolCall.from_h(hash)
    when 'compaction' then ACP::Types::Unstable::CursorAnchor::Compaction.from_h(hash)
    else hash
    end
  end
end
