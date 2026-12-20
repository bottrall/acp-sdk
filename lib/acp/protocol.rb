# frozen_string_literal: true

module ACP::Protocol
  PROTOCOL_VERSION = 1 #: Integer

  extend self

  # @rbs capabilities: untyped
  # @rbs path: Array[Symbol]
  # @rbs return: bool
  def advertised?(capabilities, path)
    value = path.reduce(capabilities) { |node, name| node.respond_to?(name) ? node.public_send(name) : nil } #: untyped
    value ? true : false
  end

  # @rbs capabilities: (ACP::Types::AgentCapabilities | ACP::Types::Unstable::AgentCapabilities | Hash[String, untyped])
  # @rbs unstable: bool
  # @rbs return: bool
  def mcp_acp_advertised?(capabilities, unstable: ACP::Types.unstable_enabled?)
    return false unless unstable

    mcp =
      case capabilities
      when ACP::Types::AgentCapabilities, ACP::Types::Unstable::AgentCapabilities
        capabilities.mcp_capabilities #: ACP::Types::McpCapabilities | ACP::Types::Unstable::McpCapabilities?
      when Hash
        ACP::Types.parse(ACP::Types::Unstable::McpCapabilities, capabilities['mcpCapabilities'])
      end
    return false unless mcp.is_a?(ACP::Types::Unstable::McpCapabilities)

    mcp.acp ? true : false
  end

  # @rbs capabilities: Hash[String, untyped]
  # @rbs unstable: bool
  # @rbs return: bool
  def auth_status_advertised?(capabilities, unstable: ACP::Types.unstable_enabled?)
    return false unless unstable

    auth = ACP::Types.parse(ACP::Types::Unstable::AgentAuthCapabilities, capabilities['auth'])
    return false unless auth.is_a?(ACP::Types::Unstable::AgentAuthCapabilities)

    auth.status ? true : false
  end

  # @rbs capabilities: Hash[String, untyped]
  # @rbs unstable: bool
  # @rbs return: ACP::Types::Unstable::ClientCapabilities?
  def unstable_client_capabilities(capabilities, unstable: ACP::Types.unstable_enabled?)
    return unless unstable

    parsed = ACP::Types.parse(ACP::Types::Unstable::ClientCapabilities, capabilities.slice('session'))
    parsed unless parsed.is_a?(ACP::Types::ParseError)
  end
end
