# frozen_string_literal: true

class ACP::Types::StateUpdate::Idle
  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @dynamic stop_reason
  attr_reader :stop_reason #: ACP::Types::StateUpdate::Idle::StopReason::t

  # @rbs meta: Hash[String, untyped]?
  # @rbs stop_reason: ACP::Types::StateUpdate::Idle::StopReason::t
  # @rbs return: void
  def initialize(stop_reason:, meta: nil)
    @meta = meta
    @stop_reason = stop_reason
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::StateUpdate::Idle
  def self.from_h(hash)
    new(meta: hash['_meta'], stop_reason: ACP::Types::StateUpdate::Idle::StopReason.from_h(hash))
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'state' => 'idle', '_meta' => meta }.compact.merge(stop_reason.to_h)
  end
end
