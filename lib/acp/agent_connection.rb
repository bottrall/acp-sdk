# frozen_string_literal: true

class ACP::AgentConnection
  # @rbs @transport: ACP::Transport::Stdio
  # @rbs @capabilities: ACP::Types::AgentCapabilities
  # @rbs @agent_info: ACP::Types::Implementation?
  # @rbs @auth_methods: Array[ACP::Types::AuthMethod::t]
  # @rbs @factory: ^(ACP::AgentConnection::Client) -> ACP::AgentConnection::_Agent
  # @rbs @extension_requests: Hash[String, ^(untyped) -> untyped]
  # @rbs @extension_notifications: Hash[String, ^(untyped) -> void]
  # @rbs @logger: ACP::Transport::_Logger

  OPTIONAL_ROUTES = [
    OptionalRoute.new(
      rpc_method: 'authenticate',
      type: ACP::Types::AuthenticateRequest,
      agent_method: :authenticate,
      path: %i[auth_methods any?]
    ) { |agent, request| agent.authenticate(request) },
    OptionalRoute.new(
      rpc_method: 'session/load',
      type: ACP::Types::LoadSessionRequest,
      agent_method: :load_session,
      path: %i[agent_capabilities load_session],
      session_setup: true
    ) { |agent, request| agent.load_session(request) },
    OptionalRoute.new(
      rpc_method: 'session/list',
      type: ACP::Types::ListSessionsRequest,
      agent_method: :list_sessions,
      path: %i[agent_capabilities session_capabilities list]
    ) { |agent, request| agent.list_sessions(request) },
    OptionalRoute.new(
      rpc_method: 'session/resume',
      type: ACP::Types::ResumeSessionRequest,
      agent_method: :resume_session,
      path: %i[agent_capabilities session_capabilities resume],
      session_setup: true
    ) { |agent, request| agent.resume_session(request) },
    OptionalRoute.new(
      rpc_method: 'session/close',
      type: ACP::Types::CloseSessionRequest,
      agent_method: :close_session,
      path: %i[agent_capabilities session_capabilities close]
    ) { |agent, request| agent.close_session(request) },
    OptionalRoute.new(
      rpc_method: 'session/delete',
      type: ACP::Types::DeleteSessionRequest,
      agent_method: :delete_session,
      path: %i[agent_capabilities session_capabilities delete]
    ) { |agent, request| agent.delete_session(request) },
    OptionalRoute.new(
      rpc_method: 'logout',
      type: ACP::Types::LogoutRequest,
      agent_method: :logout,
      path: %i[agent_capabilities auth logout]
    ) { |agent, request| agent.logout(request) },
    OptionalRoute.new(
      rpc_method: 'session/options',
      type: ACP::Types::SessionOptionsRequest,
      agent_method: :session_options,
      path: %i[agent_capabilities session_capabilities options]
    ) { |agent, request| agent.session_options(request) },
    OptionalRoute.new(
      rpc_method: 'session/set_title',
      type: ACP::Types::SetSessionTitleRequest,
      agent_method: :change_session_title,
      path: %i[agent_capabilities session_capabilities title]
    ) { |agent, request| agent.change_session_title(request) },
    OptionalRoute.new(
      rpc_method: 'auth/status',
      type: ACP::Types::AuthStatusRequest,
      agent_method: :auth_status,
      path: %i[agent_capabilities auth status]
    ) { |agent, request| agent.auth_status(request) },
    OptionalRoute.new(
      rpc_method: 'session/set_mode',
      type: ACP::Types::SetSessionModeRequest,
      agent_method: :change_session_mode,
      path: nil
    ) { |agent, request| agent.change_session_mode(request) },
    OptionalRoute.new(
      rpc_method: 'session/set_config_option',
      type: ACP::Types::SetSessionConfigOptionRequest,
      agent_method: :change_session_config_option,
      path: nil
    ) { |agent, request| agent.change_session_config_option(request) }
  ].freeze #: Array[ACP::AgentConnection::OptionalRoute]

  # @rbs transport: ACP::Transport::Stdio
  # @rbs capabilities: ACP::Types::AgentCapabilities
  # @rbs agent_info: ACP::Types::Implementation?
  # @rbs auth_methods: Array[ACP::Types::AuthMethod::t]
  # @rbs extension_requests: Hash[String, ^(untyped) -> untyped]
  # @rbs extension_notifications: Hash[String, ^(untyped) -> void]
  # @rbs logger: ACP::Transport::_Logger
  # @rbs &factory: (ACP::AgentConnection::Client) -> ACP::AgentConnection::_Agent
  # @rbs return: void
  def initialize(
    transport:,
    capabilities:,
    agent_info: nil,
    auth_methods: [],
    extension_requests: {},
    extension_notifications: {},
    logger: ACP::Transport::StderrLogger.new,
    &factory
  )
    @transport = transport
    @logger = logger
    @capabilities = capabilities
    @agent_info = agent_info
    @auth_methods = auth_methods
    @extension_requests = extension_requests
    @extension_notifications = extension_notifications
    ACP::Extensions.validate_names(extension_requests.keys + extension_notifications.keys)
    @factory = factory
  end

  # @rbs unstable: bool
  # @rbs return: Thread
  def start(unstable: ACP::Types.unstable_enabled?)
    client = ACP::AgentConnection::Client.new(
      peer: @transport,
      mcp_advertised: mcp_acp_advertised?,
      auth_status_advertised: ACP::Protocol.advertised?(@capabilities, %i[auth status]),
      quota_advertised: ACP::Protocol.advertised?(@capabilities, %i[quota])
    )
    agent = @factory.call(client)
    routes = OPTIONAL_ROUTES + unstable_routes(unstable)
    widest_response = initialize_response(@auth_methods)
    missing = routes.select { |route| route.advertised?(widest_response) && !agent.respond_to?(route.agent_method) }
    unless missing.empty?
      raise ArgumentError, "initialize advertises methods the agent lacks: #{missing.map(&:agent_method).join(', ')}"
    end

    if mcp_acp_advertised? && !agent.respond_to?(:mcp_message_notification)
      raise ArgumentError, 'initialize advertises mcpCapabilities.acp but the agent lacks mcp_message_notification'
    end

    routed = routes.select { |route| route.routed?(widest_response, agent) }
    @transport.start(
      requests: requests(agent, client, routed).merge(@extension_requests),
      notifications: notifications(agent).merge(@extension_notifications)
    )
  end

  private

  # @rbs agent: ACP::AgentConnection::_Agent
  # @rbs client: ACP::AgentConnection::Client
  # @rbs optional: Array[ACP::AgentConnection::OptionalRoute]
  # @rbs return: Hash[String, ^(untyped) -> (ACP::Transport::_Response | ACP::RequestError | ACP::Transport::Reply)]
  def requests(agent, client, optional)
    full = agent #: ACP::AgentConnection::_FullAgent
    optional_requests = optional.to_h do |entry|
      handler = route(entry.type, session_setup: entry.session_setup) { |request| entry.handle.call(full, request) }
      [entry.rpc_method, handler]
    end
    {
      'initialize' => route(ACP::Types::InitializeRequest) { |request, params| connect(client, request, params) },
      'session/new' =>
        route(ACP::Types::NewSessionRequest, session_setup: true) { |request| new_session(agent, request) },
      'session/prompt' => route(ACP::Types::PromptRequest) { |request| agent.prompt(request) }
    }.merge(optional_requests)
  end

  # @rbs unstable: bool
  # @rbs return: Array[ACP::AgentConnection::OptionalRoute]
  def unstable_routes(unstable)
    return [] unless unstable

    [
      OptionalRoute.new(
        rpc_method: 'session/fork',
        type: ACP::Types::Unstable::ForkSessionRequest,
        agent_method: :fork_session,
        path: %i[agent_capabilities session_capabilities fork],
        session_setup: true
      ) { |agent, request| agent.fork_session(request) },
      OptionalRoute.new(
        rpc_method: 'session/archive',
        type: ACP::Types::Unstable::ArchiveSessionRequest,
        agent_method: :archive_session,
        path: %i[agent_capabilities session_capabilities archive]
      ) { |agent, request| agent.archive_session(request) },
      OptionalRoute.new(
        rpc_method: 'session/unarchive',
        type: ACP::Types::Unstable::UnarchiveSessionRequest,
        agent_method: :unarchive_session,
        path: %i[agent_capabilities session_capabilities archive]
      ) { |agent, request| agent.unarchive_session(request) },
      OptionalRoute.new(
        rpc_method: 'session/status',
        type: ACP::Types::Unstable::SessionStatusRequest,
        agent_method: :session_status,
        path: %i[agent_capabilities session_capabilities status]
      ) { |agent, request| agent.session_status(request) },
      OptionalRoute.new(
        rpc_method: 'providers/list',
        type: ACP::Types::Unstable::ListProvidersRequest,
        agent_method: :list_providers,
        path: %i[agent_capabilities providers]
      ) { |agent, request| agent.list_providers(request) },
      OptionalRoute.new(
        rpc_method: 'providers/set',
        type: ACP::Types::Unstable::SetProviderRequest,
        agent_method: :set_provider,
        path: %i[agent_capabilities providers]
      ) { |agent, request| agent.set_provider(request) },
      OptionalRoute.new(
        rpc_method: 'providers/disable',
        type: ACP::Types::Unstable::DisableProviderRequest,
        agent_method: :disable_provider,
        path: %i[agent_capabilities providers]
      ) { |agent, request| agent.disable_provider(request) },
      OptionalRoute.new(
        rpc_method: 'quota/status',
        type: ACP::Types::Unstable::QuotaStatusRequest,
        agent_method: :quota_status,
        path: %i[agent_capabilities quota]
      ) { |agent, request| agent.quota_status(request) }
    ]
  end

  # @rbs agent: ACP::AgentConnection::_Agent
  # @rbs return: Hash[String, ^(untyped) -> void]
  def notifications(agent)
    routes = { 'session/cancel' => ->(params) { cancel(agent, params) } }
    return routes unless mcp_acp_advertised?

    routes.merge('mcp/message' => ->(params) { mcp_message_notification(agent, params) })
  end

  # @rbs agent: ACP::AgentConnection::_Agent
  # @rbs params: untyped
  # @rbs return: void
  def cancel(agent, params)
    notification = ACP::Types.parse(ACP::Types::CancelNotification, params)
    if notification.is_a?(ACP::Types::ParseError)
      @logger.warn("dropped malformed session/cancel: #{notification.message}")
    else
      agent.cancel(notification)
    end
  end

  # @rbs return: bool
  def mcp_acp_advertised?
    ACP::Protocol.mcp_acp_advertised?(@capabilities)
  end

  # @rbs agent: ACP::AgentConnection::_Agent
  # @rbs params: untyped
  # @rbs return: void
  def mcp_message_notification(agent, params)
    notification = ACP::Types.parse(ACP::Types::Unstable::MessageMcpNotification, params)
    if notification.is_a?(ACP::Types::ParseError)
      @logger.warn("dropped malformed mcp/message: #{notification.message}")
    else
      hook = agent #: ACP::AgentConnection::_Agent & ACP::AgentConnection::_McpMessageNotification
      hook.mcp_message_notification(notification)
    end
  end

  # @rbs type: ACP::Transport::_Parser
  # @rbs session_setup: bool
  # @rbs &: (untyped, Hash[String, untyped]) ->
  #   (ACP::Transport::_Response | ACP::RequestError | ACP::Transport::Reply)
  # @rbs return: ^(untyped) -> (ACP::Transport::_Response | ACP::RequestError | ACP::Transport::Reply)
  def route(type, session_setup: false, &)
    lambda do |params|
      request = ACP::Types.parse(type, params)
      next ACP::RequestError.invalid_params([request.message]) if request.is_a?(ACP::Types::ParseError)

      refusal = session_setup_refusal(request.system_prompt, request.config_options) if session_setup
      refusal || yield(request, params)
    end
  end

  # @rbs system_prompt: ACP::Types::SystemPrompt?
  # @rbs config_options: Array[ACP::Types::InitialSessionConfigOption]?
  # @rbs return: ACP::RequestError?
  def session_setup_refusal(system_prompt, config_options)
    system_prompt_refusal(system_prompt) || config_options_refusal(config_options)
  end

  # @rbs system_prompt: ACP::Types::SystemPrompt?
  # @rbs return: ACP::RequestError?
  def system_prompt_refusal(system_prompt)
    return unless system_prompt

    advertised = @capabilities.session_capabilities&.system_prompt
    return ACP::RequestError.unadvertised_agent_param('sessionCapabilities.systemPrompt') unless advertised

    mode = system_prompt.mode
    return if mode == ACP::Types::SystemPromptMode::APPEND
    return if mode == ACP::Types::SystemPromptMode::OVERRIDE && advertised.mode&.override

    ACP::RequestError.unadvertised_agent_param("sessionCapabilities.systemPrompt.mode.#{mode}")
  end

  # @rbs config_options: Array[ACP::Types::InitialSessionConfigOption]?
  # @rbs return: ACP::RequestError?
  def config_options_refusal(config_options)
    return unless config_options&.any?
    return if @capabilities.session_capabilities&.options

    ACP::RequestError.unadvertised_agent_param('sessionCapabilities.options')
  end

  # @rbs client: ACP::AgentConnection::Client
  # @rbs request: ACP::Types::InitializeRequest
  # @rbs params: Hash[String, untyped]
  # @rbs return: ACP::Transport::Reply
  def connect(client, request, params)
    capabilities = request.client_capabilities || ACP::Types::ClientCapabilities.new
    client.capabilities = capabilities
    client.unstable_capabilities = ACP::Protocol.unstable_client_capabilities(params['clientCapabilities'] || {})
    response = initialize_response(auth_methods(capabilities))
    ACP::Transport::Reply.new(result: response, after: -> { client.initialized = true })
  end

  # @rbs auth_methods: Array[ACP::Types::AuthMethod::t]
  # @rbs return: ACP::Types::InitializeResponse
  def initialize_response(auth_methods)
    ACP::Types::InitializeResponse.new(
      protocol_version: ACP::Protocol::PROTOCOL_VERSION,
      agent_capabilities: @capabilities,
      auth_methods:,
      agent_info: @agent_info
    )
  end

  # @rbs capabilities: ACP::Types::ClientCapabilities
  # @rbs return: Array[ACP::Types::AuthMethod::t]
  def auth_methods(capabilities)
    return @auth_methods if capabilities.auth&.terminal

    @auth_methods.reject { |method| terminal_auth_method?(method) }
  end

  # @rbs method: ACP::Types::AuthMethod::t
  # @rbs return: bool
  def terminal_auth_method?(method)
    method.is_a?(ACP::Types::AuthMethod::Terminal) || (method.is_a?(Hash) && method['type'] == 'terminal')
  end

  # @rbs agent: ACP::AgentConnection::_Agent
  # @rbs request: ACP::Types::NewSessionRequest
  # @rbs return: (ACP::Types::NewSessionResponse | ACP::RequestError | ACP::Transport::Reply)
  def new_session(agent, request)
    response = agent.new_session(request)
    return response unless response.is_a?(ACP::Types::NewSessionResponse) && agent.respond_to?(:session_created)

    hook = agent #: ACP::AgentConnection::_Agent & ACP::AgentConnection::_SessionCreated
    ACP::Transport::Reply.new(result: response, after: -> { hook.session_created(response) })
  end
end
