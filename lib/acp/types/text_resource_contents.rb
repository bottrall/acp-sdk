# frozen_string_literal: true

class ACP::Types::TextResourceContents
  # @dynamic mime_type
  attr_reader :mime_type #: String?

  # @dynamic text
  attr_reader :text #: String

  # @dynamic uri
  attr_reader :uri #: String

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs mime_type: String?
  # @rbs text: String
  # @rbs uri: String
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(text:, uri:, mime_type: nil, meta: nil)
    @mime_type = mime_type
    @text = text
    @uri = uri
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::TextResourceContents
  def self.from_h(hash)
    new(
      mime_type: ACP::Types::Check.string(hash['mimeType'], 'mimeType', allow_nil: true),
      text: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'text'), 'text'),
      uri: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'uri'), 'uri'),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'text' => text, 'uri' => uri, 'mimeType' => mime_type, '_meta' => meta }.compact
  end
end
