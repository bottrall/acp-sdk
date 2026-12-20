# frozen_string_literal: true

module ACP::Types::StateUpdate::Idle::StopReason
  # @rbs!
  #   type t = ACP::Types::StateUpdate::Idle::StopReason::EndTurn
  #          | ACP::Types::StateUpdate::Idle::StopReason::MaxTokens
  #          | ACP::Types::StateUpdate::Idle::StopReason::MaxTurnRequests
  #          | ACP::Types::StateUpdate::Idle::StopReason::Refusal
  #          | ACP::Types::StateUpdate::Idle::StopReason::Cancelled
  #          | ACP::Types::StateUpdate::Idle::StopReason::Error
  #          | ACP::Types::StateUpdate::Idle::StopReason::None
  #          | Hash[String, untyped]

  # @rbs hash: Hash[String, untyped]
  # @rbs return: t
  def self.from_h(hash)
    case hash['stopReason']
    when 'end_turn' then ACP::Types::StateUpdate::Idle::StopReason::EndTurn.from_h(hash)
    when 'max_tokens' then ACP::Types::StateUpdate::Idle::StopReason::MaxTokens.from_h(hash)
    when 'max_turn_requests' then ACP::Types::StateUpdate::Idle::StopReason::MaxTurnRequests.from_h(hash)
    when 'refusal' then ACP::Types::StateUpdate::Idle::StopReason::Refusal.from_h(hash)
    when 'cancelled' then ACP::Types::StateUpdate::Idle::StopReason::Cancelled.from_h(hash)
    when 'error' then ACP::Types::StateUpdate::Idle::StopReason::Error.from_h(hash)
    when nil then ACP::Types::StateUpdate::Idle::StopReason::None.from_h(hash)
    else hash
    end
  end
end
