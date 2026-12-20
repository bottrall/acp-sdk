# frozen_string_literal: true

class ACP::Types::Unstable::PromptSuggestionsCapabilities
  # @dynamic image
  attr_reader :image #: ACP::Types::Unstable::PromptSuggestionsImageCapabilities?

  # @dynamic audio
  attr_reader :audio #: ACP::Types::Unstable::PromptSuggestionsAudioCapabilities?

  # @dynamic embedded_context
  attr_reader :embedded_context #: ACP::Types::Unstable::PromptSuggestionsEmbeddedContextCapabilities?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs image: ACP::Types::Unstable::PromptSuggestionsImageCapabilities?
  # @rbs audio: ACP::Types::Unstable::PromptSuggestionsAudioCapabilities?
  # @rbs embedded_context: ACP::Types::Unstable::PromptSuggestionsEmbeddedContextCapabilities?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(image: nil, audio: nil, embedded_context: nil, meta: nil)
    @image = image
    @audio = audio
    @embedded_context = embedded_context
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::PromptSuggestionsCapabilities
  def self.from_h(hash)
    new(
      image: ACP::Types::Check.object(
        hash['image'],
        'image',
        ACP::Types::Unstable::PromptSuggestionsImageCapabilities,
        allow_nil: true
      ),
      audio: ACP::Types::Check.object(
        hash['audio'],
        'audio',
        ACP::Types::Unstable::PromptSuggestionsAudioCapabilities,
        allow_nil: true
      ),
      embedded_context: ACP::Types::Check.object(
        hash['embeddedContext'],
        'embeddedContext',
        ACP::Types::Unstable::PromptSuggestionsEmbeddedContextCapabilities,
        allow_nil: true
      ),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    {
      'image' => image&.to_h,
      'audio' => audio&.to_h,
      'embeddedContext' => embedded_context&.to_h,
      '_meta' => meta
    }.compact
  end
end
