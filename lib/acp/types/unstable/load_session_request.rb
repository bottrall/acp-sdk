# frozen_string_literal: true

class ACP::Types::Unstable::LoadSessionRequest
  # @dynamic mcp_servers
  attr_reader :mcp_servers #: Array[ACP::Types::Unstable::McpServer::t]

  # @dynamic cwd
  attr_reader :cwd #: String

  # @dynamic additional_directories
  attr_reader :additional_directories #: Array[String]?

  # @dynamic session_id
  attr_reader :session_id #: String

  # @dynamic system_prompt
  attr_reader :system_prompt #: ACP::Types::SystemPrompt?

  # @dynamic config_options
  attr_reader :config_options #: Array[ACP::Types::Unstable::InitialSessionConfigOption]?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs mcp_servers: Array[ACP::Types::Unstable::McpServer::t]
  # @rbs cwd: String
  # @rbs additional_directories: Array[String]?
  # @rbs session_id: String
  # @rbs system_prompt: ACP::Types::SystemPrompt?
  # @rbs config_options: Array[ACP::Types::Unstable::InitialSessionConfigOption]?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(
    mcp_servers:,
    cwd:,
    session_id:,
    additional_directories: nil,
    system_prompt: nil,
    config_options: nil,
    meta: nil
  )
    @mcp_servers = mcp_servers
    @cwd = cwd
    @additional_directories = additional_directories
    @session_id = session_id
    @system_prompt = system_prompt
    @config_options = config_options
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::LoadSessionRequest
  def self.from_h(hash)
    mcp_servers = ACP::Types::Check.array(
      ACP::Types::Check.key(hash, 'mcpServers'),
      'mcpServers',
      allow_nil: true
    ) do |item, path|
      ACP::Types::Check.object(item, path, ACP::Types::Unstable::McpServer)
    end || []
    additional_directories = ACP::Types::Check.array(
      hash['additionalDirectories'],
      'additionalDirectories',
      allow_nil: true
    ) do |item, path|
      ACP::Types::Check.string(item, path)
    end
    config_options = ACP::Types::Check.array(hash['configOptions'], 'configOptions', allow_nil: true) do |item, path|
      ACP::Types::Check.object(item, path, ACP::Types::Unstable::InitialSessionConfigOption)
    end
    new(
      mcp_servers:,
      cwd: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'cwd'), 'cwd'),
      additional_directories:,
      session_id: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'sessionId'), 'sessionId'),
      system_prompt: ACP::Types::Check.object(
        hash['systemPrompt'],
        'systemPrompt',
        ACP::Types::SystemPrompt,
        allow_nil: true
      ),
      config_options:,
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    {
      'mcpServers' => mcp_servers.map(&:to_h),
      'cwd' => cwd,
      'sessionId' => session_id,
      'additionalDirectories' => additional_directories,
      'systemPrompt' => system_prompt&.to_h,
      'configOptions' => config_options&.map(&:to_h),
      '_meta' => meta
    }.compact
  end
end
