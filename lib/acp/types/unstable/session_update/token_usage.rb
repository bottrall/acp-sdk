# frozen_string_literal: true

class ACP::Types::Unstable::SessionUpdate::TokenUsage
  # @dynamic usage
  attr_reader :usage #: ACP::Types::Unstable::Usage

  # @dynamic model
  attr_reader :model #: String?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs usage: ACP::Types::Unstable::Usage
  # @rbs model: String?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(usage:, model: nil, meta: nil)
    @usage = usage
    @model = model
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::SessionUpdate::TokenUsage
  def self.from_h(hash)
    new(
      usage: ACP::Types::Check.object(ACP::Types::Check.key(hash, 'usage'), 'usage', ACP::Types::Unstable::Usage),
      model: ACP::Types::Check.string(hash['model'], 'model', allow_nil: true),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'sessionUpdate' => 'token_usage', 'usage' => usage.to_h, 'model' => model, '_meta' => meta }.compact
  end
end
