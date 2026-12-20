# frozen_string_literal: true

class ACP::Types::SessionSystemPromptCapabilities
  # @dynamic mode
  attr_reader :mode #: ACP::Types::SessionSystemPromptModeCapabilities?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs mode: ACP::Types::SessionSystemPromptModeCapabilities?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(mode: nil, meta: nil)
    @mode = mode
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::SessionSystemPromptCapabilities
  def self.from_h(hash)
    new(
      mode: ACP::Types::Check.object(
        hash['mode'],
        'mode',
        ACP::Types::SessionSystemPromptModeCapabilities,
        allow_nil: true
      ),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'mode' => mode&.to_h, '_meta' => meta }.compact
  end
end
