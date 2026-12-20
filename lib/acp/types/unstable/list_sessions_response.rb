# frozen_string_literal: true

class ACP::Types::Unstable::ListSessionsResponse
  # @dynamic sessions
  attr_reader :sessions #: Array[ACP::Types::Unstable::SessionInfo]

  # @dynamic next_cursor
  attr_reader :next_cursor #: String?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs sessions: Array[ACP::Types::Unstable::SessionInfo]
  # @rbs next_cursor: String?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(sessions:, next_cursor: nil, meta: nil)
    @sessions = sessions
    @next_cursor = next_cursor
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::ListSessionsResponse
  def self.from_h(hash)
    sessions = ACP::Types::Check.array(ACP::Types::Check.key(hash, 'sessions'), 'sessions') do |item, path|
      ACP::Types::Check.object(item, path, ACP::Types::Unstable::SessionInfo)
    end
    new(
      sessions:,
      next_cursor: ACP::Types::Check.string(hash['nextCursor'], 'nextCursor', allow_nil: true),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'sessions' => sessions.map(&:to_h), 'nextCursor' => next_cursor, '_meta' => meta }.compact
  end
end
