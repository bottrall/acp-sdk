# frozen_string_literal: true

class ACP::Types::Unstable::QuotaPool
  # @dynamic pool_id
  attr_reader :pool_id #: String

  # @dynamic label
  attr_reader :label #: String?

  # @dynamic description
  attr_reader :description #: String?

  # @dynamic url
  attr_reader :url #: String?

  # @dynamic state
  attr_reader :state #: String?

  # @dynamic meters
  attr_reader :meters #: Array[ACP::Types::Unstable::QuotaMeter]

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs pool_id: String
  # @rbs label: String?
  # @rbs description: String?
  # @rbs url: String?
  # @rbs state: String?
  # @rbs meters: Array[ACP::Types::Unstable::QuotaMeter]
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(pool_id:, meters:, label: nil, description: nil, url: nil, state: nil, meta: nil)
    @pool_id = pool_id
    @label = label
    @description = description
    @url = url
    @state = state
    @meters = meters
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::QuotaPool
  def self.from_h(hash)
    meters = ACP::Types::Check.array(ACP::Types::Check.key(hash, 'meters'), 'meters') do |item, path|
      ACP::Types::Check.object(item, path, ACP::Types::Unstable::QuotaMeter)
    end
    new(
      pool_id: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'poolId'), 'poolId'),
      label: ACP::Types::Check.string(hash['label'], 'label', allow_nil: true),
      description: ACP::Types::Check.string(hash['description'], 'description', allow_nil: true),
      url: ACP::Types::Check.string(hash['url'], 'url', allow_nil: true),
      state: hash['state'],
      meters:,
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    {
      'poolId' => pool_id,
      'meters' => meters.map(&:to_h),
      'label' => label,
      'description' => description,
      'url' => url,
      'state' => state,
      '_meta' => meta
    }.compact
  end
end
