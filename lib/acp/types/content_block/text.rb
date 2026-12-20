# frozen_string_literal: true

class ACP::Types::ContentBlock::Text
  # @dynamic annotations
  attr_reader :annotations #: ACP::Types::Annotations?

  # @dynamic text
  attr_reader :text #: String

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs annotations: ACP::Types::Annotations?
  # @rbs text: String
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(text:, annotations: nil, meta: nil)
    @annotations = annotations
    @text = text
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::ContentBlock::Text
  def self.from_h(hash)
    new(
      annotations: ACP::Types::Check.object(
        hash['annotations'],
        'annotations',
        ACP::Types::Annotations,
        allow_nil: true
      ),
      text: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'text'), 'text'),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'type' => 'text', 'text' => text, 'annotations' => annotations&.to_h, '_meta' => meta }.compact
  end
end
