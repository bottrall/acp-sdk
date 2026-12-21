# frozen_string_literal: true

class ACP::Types::Unstable::AgentCapabilities
  # @dynamic load_session
  attr_reader :load_session #: bool?

  # @dynamic prompt_capabilities
  attr_reader :prompt_capabilities #: ACP::Types::PromptCapabilities?

  # @dynamic mcp_capabilities
  attr_reader :mcp_capabilities #: ACP::Types::Unstable::McpCapabilities?

  # @dynamic session_capabilities
  attr_reader :session_capabilities #: ACP::Types::Unstable::SessionCapabilities?

  # @dynamic auth
  attr_reader :auth #: ACP::Types::AgentAuthCapabilities?

  # @dynamic providers
  attr_reader :providers #: ACP::Types::Unstable::ProvidersCapabilities?

  # @dynamic quota
  attr_reader :quota #: ACP::Types::Unstable::QuotaCapabilities?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs load_session: bool?
  # @rbs prompt_capabilities: ACP::Types::PromptCapabilities?
  # @rbs mcp_capabilities: ACP::Types::Unstable::McpCapabilities?
  # @rbs session_capabilities: ACP::Types::Unstable::SessionCapabilities?
  # @rbs auth: ACP::Types::AgentAuthCapabilities?
  # @rbs providers: ACP::Types::Unstable::ProvidersCapabilities?
  # @rbs quota: ACP::Types::Unstable::QuotaCapabilities?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(
    load_session: nil,
    prompt_capabilities: nil,
    mcp_capabilities: nil,
    session_capabilities: nil,
    auth: nil,
    providers: nil,
    quota: nil,
    meta: nil
  )
    @load_session = load_session
    @prompt_capabilities = prompt_capabilities
    @mcp_capabilities = mcp_capabilities
    @session_capabilities = session_capabilities
    @auth = auth
    @providers = providers
    @quota = quota
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::AgentCapabilities
  def self.from_h(hash)
    new(
      load_session: ACP::Types::Check.boolean(hash['loadSession'], 'loadSession', allow_nil: true),
      prompt_capabilities: ACP::Types::Check.object(
        hash['promptCapabilities'],
        'promptCapabilities',
        ACP::Types::PromptCapabilities,
        allow_nil: true
      ),
      mcp_capabilities: ACP::Types::Check.object(
        hash['mcpCapabilities'],
        'mcpCapabilities',
        ACP::Types::Unstable::McpCapabilities,
        allow_nil: true
      ),
      session_capabilities: ACP::Types::Check.object(
        hash['sessionCapabilities'],
        'sessionCapabilities',
        ACP::Types::Unstable::SessionCapabilities,
        allow_nil: true
      ),
      auth: ACP::Types::Check.object(hash['auth'], 'auth', ACP::Types::AgentAuthCapabilities, allow_nil: true),
      providers: ACP::Types::Check.object(
        hash['providers'],
        'providers',
        ACP::Types::Unstable::ProvidersCapabilities,
        allow_nil: true
      ),
      quota: ACP::Types::Check.object(hash['quota'], 'quota', ACP::Types::Unstable::QuotaCapabilities, allow_nil: true),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    {
      'loadSession' => load_session,
      'promptCapabilities' => prompt_capabilities&.to_h,
      'mcpCapabilities' => mcp_capabilities&.to_h,
      'sessionCapabilities' => session_capabilities&.to_h,
      'auth' => auth&.to_h,
      'providers' => providers&.to_h,
      'quota' => quota&.to_h,
      '_meta' => meta
    }.compact
  end
end
