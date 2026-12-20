# frozen_string_literal: true

module ACP::Types
  # @rbs return: bool
  def self.unstable_enabled?
    !defined?(ACP::Types::Unstable).nil?
  end

  # @rbs type: ACP::Transport::_Parser
  # @rbs payload: untyped
  # @rbs return: untyped
  def self.parse(type, payload)
    ACP::Types::Check.object(payload, [], type)
  rescue ACP::Types::ParseError => e
    e
  end
end
