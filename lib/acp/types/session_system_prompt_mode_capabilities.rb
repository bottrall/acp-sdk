# frozen_string_literal: true

class ACP::Types::SessionSystemPromptModeCapabilities
  # @dynamic override
  attr_reader :override #: ACP::Types::SessionSystemPromptOverrideCapabilities?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs override: ACP::Types::SessionSystemPromptOverrideCapabilities?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(override: nil, meta: nil)
    @override = override
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::SessionSystemPromptModeCapabilities
  def self.from_h(hash)
    new(
      override: ACP::Types::Check.object(
        hash['override'],
        'override',
        ACP::Types::SessionSystemPromptOverrideCapabilities,
        allow_nil: true
      ),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'override' => override&.to_h, '_meta' => meta }.compact
  end
end
