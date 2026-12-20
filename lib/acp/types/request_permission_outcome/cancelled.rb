# frozen_string_literal: true

class ACP::Types::RequestPermissionOutcome::Cancelled
  # @rbs return: void
  def initialize
    freeze
  end

  # @rbs (Hash[String, untyped] _hash) -> ACP::Types::RequestPermissionOutcome::Cancelled
  def self.from_h(_hash)
    new
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'outcome' => 'cancelled' }
  end
end
