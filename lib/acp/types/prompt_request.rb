# frozen_string_literal: true

class ACP::Types::PromptRequest
  # @dynamic session_id
  attr_reader :session_id #: String

  # @dynamic prompt
  attr_reader :prompt #: Array[ACP::Types::ContentBlock::t]

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs session_id: String
  # @rbs prompt: Array[ACP::Types::ContentBlock::t]
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(session_id:, prompt:, meta: nil)
    @session_id = session_id
    @prompt = prompt
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::PromptRequest
  def self.from_h(hash)
    prompt = ACP::Types::Check.array(ACP::Types::Check.key(hash, 'prompt'), 'prompt') do |item, path|
      ACP::Types::Check.object(item, path, ACP::Types::ContentBlock)
    end
    new(
      session_id: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'sessionId'), 'sessionId'),
      prompt:,
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'sessionId' => session_id, 'prompt' => prompt.map(&:to_h), '_meta' => meta }.compact
  end
end
