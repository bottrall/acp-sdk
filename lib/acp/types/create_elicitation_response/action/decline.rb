# frozen_string_literal: true

class ACP::Types::CreateElicitationResponse::Action::Decline
  # @rbs return: void
  def initialize
    freeze
  end

  # @rbs (Hash[String, untyped] _hash) -> ACP::Types::CreateElicitationResponse::Action::Decline
  def self.from_h(_hash)
    new
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'action' => 'decline' }
  end
end
