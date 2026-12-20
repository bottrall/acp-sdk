# frozen_string_literal: true

class ACP::Types::CreateElicitationResponse::Action::Cancel
  # @rbs return: void
  def initialize
    freeze
  end

  # @rbs (Hash[String, untyped] _hash) -> ACP::Types::CreateElicitationResponse::Action::Cancel
  def self.from_h(_hash)
    new
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'action' => 'cancel' }
  end
end
