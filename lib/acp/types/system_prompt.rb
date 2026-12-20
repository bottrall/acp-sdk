# frozen_string_literal: true

class ACP::Types::SystemPrompt
  # @dynamic mode
  attr_reader :mode #: String

  # @dynamic content
  attr_reader :content #: Array[ACP::Types::ContentBlock::t]

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs mode: String
  # @rbs content: Array[ACP::Types::ContentBlock::t]
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(mode:, content:, meta: nil)
    @mode = mode
    @content = content
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::SystemPrompt
  def self.from_h(hash)
    content = ACP::Types::Check.array(ACP::Types::Check.key(hash, 'content'), 'content') do |item, path|
      ACP::Types::Check.object(item, path, ACP::Types::ContentBlock)
    end
    new(mode: ACP::Types::Check.key(hash, 'mode'), content:, meta: hash['_meta'])
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'mode' => mode, 'content' => content.map(&:to_h), '_meta' => meta }.compact
  end
end
