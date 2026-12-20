# frozen_string_literal: true

class ACP::Types::ContentBlock::Audio
  # @dynamic annotations
  attr_reader :annotations #: ACP::Types::Annotations?

  # @dynamic data
  attr_reader :data #: String

  # @dynamic mime_type
  attr_reader :mime_type #: String

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs annotations: ACP::Types::Annotations?
  # @rbs data: String
  # @rbs mime_type: String
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(data:, mime_type:, annotations: nil, meta: nil)
    @annotations = annotations
    @data = data
    @mime_type = mime_type
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::ContentBlock::Audio
  def self.from_h(hash)
    new(
      annotations: ACP::Types::Check.object(
        hash['annotations'],
        'annotations',
        ACP::Types::Annotations,
        allow_nil: true
      ),
      data: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'data'), 'data'),
      mime_type: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'mimeType'), 'mimeType'),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    {
      'type' => 'audio',
      'data' => data,
      'mimeType' => mime_type,
      'annotations' => annotations&.to_h,
      '_meta' => meta
    }.compact
  end
end
