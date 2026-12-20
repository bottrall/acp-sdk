# frozen_string_literal: true

class ACP::Types::WriteTextFileRequest
  # @dynamic session_id
  attr_reader :session_id #: String

  # @dynamic path
  attr_reader :path #: String

  # @dynamic content
  attr_reader :content #: String

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs session_id: String
  # @rbs path: String
  # @rbs content: String
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(session_id:, path:, content:, meta: nil)
    @session_id = session_id
    @path = path
    @content = content
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::WriteTextFileRequest
  def self.from_h(hash)
    new(
      session_id: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'sessionId'), 'sessionId'),
      path: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'path'), 'path'),
      content: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'content'), 'content'),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'sessionId' => session_id, 'path' => path, 'content' => content, '_meta' => meta }.compact
  end
end
