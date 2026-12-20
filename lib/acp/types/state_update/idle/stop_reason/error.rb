# frozen_string_literal: true

class ACP::Types::StateUpdate::Idle::StopReason::Error
  # @dynamic error
  attr_reader :error #: ACP::Types::Error?

  # @rbs error: ACP::Types::Error?
  # @rbs return: void
  def initialize(error: nil)
    @error = error
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::StateUpdate::Idle::StopReason::Error
  def self.from_h(hash)
    new(error: ACP::Types::Check.object(hash['error'], 'error', ACP::Types::Error, allow_nil: true))
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'stopReason' => 'error', 'error' => error&.to_h }.compact
  end
end
