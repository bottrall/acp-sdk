# frozen_string_literal: true

class ACP::Types::WaitForTerminalExitRequest
  # @dynamic session_id
  attr_reader :session_id #: String

  # @dynamic terminal_id
  attr_reader :terminal_id #: String

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs session_id: String
  # @rbs terminal_id: String
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(session_id:, terminal_id:, meta: nil)
    @session_id = session_id
    @terminal_id = terminal_id
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::WaitForTerminalExitRequest
  def self.from_h(hash)
    new(
      session_id: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'sessionId'), 'sessionId'),
      terminal_id: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'terminalId'), 'terminalId'),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'sessionId' => session_id, 'terminalId' => terminal_id, '_meta' => meta }.compact
  end
end
