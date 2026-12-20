# frozen_string_literal: true

class ACP::Types::StateUpdate::Idle::StopReason::MaxTurnRequests
  # @rbs return: void
  def initialize
    freeze
  end

  # @rbs (Hash[String, untyped] _hash) -> ACP::Types::StateUpdate::Idle::StopReason::MaxTurnRequests
  def self.from_h(_hash)
    new
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'stopReason' => 'max_turn_requests' }
  end
end
