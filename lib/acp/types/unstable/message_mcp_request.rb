# frozen_string_literal: true

class ACP::Types::Unstable::MessageMcpRequest
  # @dynamic server_id
  attr_reader :server_id #: String

  # @dynamic request_id
  attr_reader :request_id #: String

  # @dynamic method
  attr_reader :method #: String

  # @dynamic params
  attr_reader :params #: Hash[String, untyped]?

  # @dynamic session_id
  attr_reader :session_id #: String?

  # @dynamic tool_call_id
  attr_reader :tool_call_id #: String?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs server_id: String
  # @rbs request_id: String
  # @rbs method: String
  # @rbs params: Hash[String, untyped]?
  # @rbs session_id: String?
  # @rbs tool_call_id: String?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(server_id:, request_id:, method:, params: nil, session_id: nil, tool_call_id: nil, meta: nil)
    @server_id = server_id
    @request_id = request_id
    @method = method
    @params = params
    @session_id = session_id
    @tool_call_id = tool_call_id
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::MessageMcpRequest
  def self.from_h(hash)
    new(
      server_id: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'serverId'), 'serverId'),
      request_id: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'requestId'), 'requestId'),
      method: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'method'), 'method'),
      params: hash['params'],
      session_id: ACP::Types::Check.string(hash['sessionId'], 'sessionId', allow_nil: true),
      tool_call_id: ACP::Types::Check.string(hash['toolCallId'], 'toolCallId', allow_nil: true),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    {
      'serverId' => server_id,
      'requestId' => request_id,
      'method' => method,
      'params' => params,
      'sessionId' => session_id,
      'toolCallId' => tool_call_id,
      '_meta' => meta
    }.compact
  end
end
