# frozen_string_literal: true

class ACP::Types::StateUpdate::Idle::StopReason::None
  # @rbs return: void
  def initialize
    freeze
  end

  # @rbs (Hash[String, untyped] _hash) -> ACP::Types::StateUpdate::Idle::StopReason::None
  def self.from_h(_hash)
    new
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    {}
  end
end
