# frozen_string_literal: true

class ACP::Types::Unstable::AgentAuthCapabilities
  # @dynamic status
  attr_reader :status #: ACP::Types::Unstable::AuthStatusCapabilities?

  # @dynamic logout
  attr_reader :logout #: ACP::Types::LogoutCapabilities?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs status: ACP::Types::Unstable::AuthStatusCapabilities?
  # @rbs logout: ACP::Types::LogoutCapabilities?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(status: nil, logout: nil, meta: nil)
    @status = status
    @logout = logout
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::AgentAuthCapabilities
  def self.from_h(hash)
    new(
      status: ACP::Types::Check.object(
        hash['status'],
        'status',
        ACP::Types::Unstable::AuthStatusCapabilities,
        allow_nil: true
      ),
      logout: ACP::Types::Check.object(hash['logout'], 'logout', ACP::Types::LogoutCapabilities, allow_nil: true),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'status' => status&.to_h, 'logout' => logout&.to_h, '_meta' => meta }.compact
  end
end
