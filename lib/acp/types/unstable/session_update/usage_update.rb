# frozen_string_literal: true

class ACP::Types::Unstable::SessionUpdate::UsageUpdate
  # @dynamic used
  attr_reader :used #: Integer

  # @dynamic size
  attr_reader :size #: Integer

  # @dynamic cost
  attr_reader :cost #: ACP::Types::Cost?

  # @dynamic cumulative_usage
  attr_reader :cumulative_usage #: ACP::Types::Unstable::CumulativeUsage?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs used: Integer
  # @rbs size: Integer
  # @rbs cost: ACP::Types::Cost?
  # @rbs cumulative_usage: ACP::Types::Unstable::CumulativeUsage?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(used:, size:, cost: nil, cumulative_usage: nil, meta: nil)
    @used = used
    @size = size
    @cost = cost
    @cumulative_usage = cumulative_usage
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::SessionUpdate::UsageUpdate
  def self.from_h(hash)
    new(
      used: ACP::Types::Check.integer(ACP::Types::Check.key(hash, 'used'), 'used', min: 0),
      size: ACP::Types::Check.integer(ACP::Types::Check.key(hash, 'size'), 'size', min: 0),
      cost: ACP::Types::Check.object(hash['cost'], 'cost', ACP::Types::Cost, allow_nil: true),
      cumulative_usage: ACP::Types::Check.object(
        hash['cumulativeUsage'],
        'cumulativeUsage',
        ACP::Types::Unstable::CumulativeUsage,
        allow_nil: true
      ),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    {
      'sessionUpdate' => 'usage_update',
      'used' => used,
      'size' => size,
      'cost' => cost&.to_h,
      'cumulativeUsage' => cumulative_usage&.to_h,
      '_meta' => meta
    }.compact
  end
end
