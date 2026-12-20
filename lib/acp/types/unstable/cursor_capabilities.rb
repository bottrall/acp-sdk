# frozen_string_literal: true

class ACP::Types::Unstable::CursorCapabilities
  # @dynamic fork
  attr_reader :fork #: ACP::Types::Unstable::CursorForkCapabilities?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs fork: ACP::Types::Unstable::CursorForkCapabilities?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(fork: nil, meta: nil)
    @fork = fork
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::CursorCapabilities
  def self.from_h(hash)
    new(
      fork: ACP::Types::Check.object(
        hash['fork'],
        'fork',
        ACP::Types::Unstable::CursorForkCapabilities,
        allow_nil: true
      ),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'fork' => fork&.to_h, '_meta' => meta }.compact
  end
end
