# frozen_string_literal: true

class ACP::Types::Unstable::ModelUsage
  # @dynamic model
  attr_reader :model #: String

  # @dynamic usage
  attr_reader :usage #: ACP::Types::Unstable::Usage

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs model: String
  # @rbs usage: ACP::Types::Unstable::Usage
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(model:, usage:, meta: nil)
    @model = model
    @usage = usage
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::ModelUsage
  def self.from_h(hash)
    new(
      model: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'model'), 'model'),
      usage: ACP::Types::Check.object(ACP::Types::Check.key(hash, 'usage'), 'usage', ACP::Types::Unstable::Usage),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'model' => model, 'usage' => usage.to_h, '_meta' => meta }.compact
  end
end
