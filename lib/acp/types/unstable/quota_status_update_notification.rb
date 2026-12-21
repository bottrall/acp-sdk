# frozen_string_literal: true

class ACP::Types::Unstable::QuotaStatusUpdateNotification
  # @dynamic pools
  attr_reader :pools #: Array[ACP::Types::Unstable::QuotaPool]

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs pools: Array[ACP::Types::Unstable::QuotaPool]
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(pools:, meta: nil)
    @pools = pools
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::QuotaStatusUpdateNotification
  def self.from_h(hash)
    pools = ACP::Types::Check.array(ACP::Types::Check.key(hash, 'pools'), 'pools') do |item, path|
      ACP::Types::Check.object(item, path, ACP::Types::Unstable::QuotaPool)
    end
    new(pools:, meta: hash['_meta'])
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'pools' => pools.map(&:to_h), '_meta' => meta }.compact
  end
end
