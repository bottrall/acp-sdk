# frozen_string_literal: true

class ACP::Types::Unstable::SetSessionTitleRequest
  # @dynamic session_id
  attr_reader :session_id #: String

  # @dynamic title
  attr_reader :title #: String

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs session_id: String
  # @rbs title: String
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(session_id:, title:, meta: nil)
    @session_id = session_id
    @title = title
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::SetSessionTitleRequest
  def self.from_h(hash)
    new(
      session_id: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'sessionId'), 'sessionId'),
      title: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'title'), 'title'),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'sessionId' => session_id, 'title' => title, '_meta' => meta }.compact
  end
end
