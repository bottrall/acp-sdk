# frozen_string_literal: true

class ACP::Types::ContentBlock::ResourceLink
  # @dynamic annotations
  attr_reader :annotations #: ACP::Types::Annotations?

  # @dynamic description
  attr_reader :description #: String?

  # @dynamic mime_type
  attr_reader :mime_type #: String?

  # @dynamic name
  attr_reader :name #: String

  # @dynamic size
  attr_reader :size #: Integer?

  # @dynamic title
  attr_reader :title #: String?

  # @dynamic uri
  attr_reader :uri #: String

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs annotations: ACP::Types::Annotations?
  # @rbs description: String?
  # @rbs mime_type: String?
  # @rbs name: String
  # @rbs size: Integer?
  # @rbs title: String?
  # @rbs uri: String
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(name:, uri:, annotations: nil, description: nil, mime_type: nil, size: nil, title: nil, meta: nil)
    @annotations = annotations
    @description = description
    @mime_type = mime_type
    @name = name
    @size = size
    @title = title
    @uri = uri
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::ContentBlock::ResourceLink
  def self.from_h(hash)
    new(
      annotations: ACP::Types::Check.object(
        hash['annotations'],
        'annotations',
        ACP::Types::Annotations,
        allow_nil: true
      ),
      description: ACP::Types::Check.string(hash['description'], 'description', allow_nil: true),
      mime_type: ACP::Types::Check.string(hash['mimeType'], 'mimeType', allow_nil: true),
      name: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'name'), 'name'),
      size: ACP::Types::Check.integer(hash['size'], 'size', allow_nil: true),
      title: ACP::Types::Check.string(hash['title'], 'title', allow_nil: true),
      uri: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'uri'), 'uri'),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    {
      'type' => 'resource_link',
      'name' => name,
      'uri' => uri,
      'annotations' => annotations&.to_h,
      'description' => description,
      'mimeType' => mime_type,
      'size' => size,
      'title' => title,
      '_meta' => meta
    }.compact
  end
end
