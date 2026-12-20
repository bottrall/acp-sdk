# frozen_string_literal: true

class ACP::Types::Unstable::McpServer::Acp
  # @dynamic name
  attr_reader :name #: String

  # @dynamic server_id
  attr_reader :server_id #: String

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs name: String
  # @rbs server_id: String
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(name:, server_id:, meta: nil)
    @name = name
    @server_id = server_id
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::McpServer::Acp
  def self.from_h(hash)
    new(
      name: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'name'), 'name'),
      server_id: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'serverId'), 'serverId'),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'type' => 'acp', 'name' => name, 'serverId' => server_id, '_meta' => meta }.compact
  end
end
