# frozen_string_literal: true

class ACP::Types::Unstable::PromptSuggestion
  # @dynamic prompt
  attr_reader :prompt #: Array[ACP::Types::ContentBlock::t]

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs prompt: Array[ACP::Types::ContentBlock::t]
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(prompt:, meta: nil)
    @prompt = prompt
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::PromptSuggestion
  def self.from_h(hash)
    prompt = ACP::Types::Check.array(ACP::Types::Check.key(hash, 'prompt'), 'prompt') do |item, path|
      ACP::Types::Check.object(item, path, ACP::Types::ContentBlock)
    end
    new(prompt:, meta: hash['_meta'])
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'prompt' => prompt.map(&:to_h), '_meta' => meta }.compact
  end
end
