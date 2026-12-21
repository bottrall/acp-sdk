# frozen_string_literal: true

class ACP::Types::Unstable::QuotaMeter
  # @dynamic meter_id
  attr_reader :meter_id #: String

  # @dynamic label
  attr_reader :label #: String?

  # @dynamic used_percent
  attr_reader :used_percent #: Numeric?

  # @dynamic used
  attr_reader :used #: Numeric?

  # @dynamic limit
  attr_reader :limit #: Numeric?

  # @dynamic remaining
  attr_reader :remaining #: Numeric?

  # @dynamic unit
  attr_reader :unit #: String?

  # @dynamic window
  attr_reader :window #: String?

  # @dynamic resets_at
  attr_reader :resets_at #: String?

  # @dynamic status
  attr_reader :status #: String?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs meter_id: String
  # @rbs label: String?
  # @rbs used_percent: Numeric?
  # @rbs used: Numeric?
  # @rbs limit: Numeric?
  # @rbs remaining: Numeric?
  # @rbs unit: String?
  # @rbs window: String?
  # @rbs resets_at: String?
  # @rbs status: String?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(
    meter_id:,
    label: nil,
    used_percent: nil,
    used: nil,
    limit: nil,
    remaining: nil,
    unit: nil,
    window: nil,
    resets_at: nil,
    status: nil,
    meta: nil
  )
    @meter_id = meter_id
    @label = label
    @used_percent = used_percent
    @used = used
    @limit = limit
    @remaining = remaining
    @unit = unit
    @window = window
    @resets_at = resets_at
    @status = status
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::QuotaMeter
  def self.from_h(hash)
    new(
      meter_id: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'meterId'), 'meterId'),
      label: ACP::Types::Check.string(hash['label'], 'label', allow_nil: true),
      used_percent: ACP::Types::Check.number(hash['usedPercent'], 'usedPercent', allow_nil: true),
      used: ACP::Types::Check.number(hash['used'], 'used', allow_nil: true),
      limit: ACP::Types::Check.number(hash['limit'], 'limit', allow_nil: true),
      remaining: ACP::Types::Check.number(hash['remaining'], 'remaining', allow_nil: true),
      unit: ACP::Types::Check.string(hash['unit'], 'unit', allow_nil: true),
      window: ACP::Types::Check.string(hash['window'], 'window', allow_nil: true),
      resets_at: ACP::Types::Check.string(hash['resetsAt'], 'resetsAt', allow_nil: true),
      status: hash['status'],
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    {
      'meterId' => meter_id,
      'label' => label,
      'usedPercent' => used_percent,
      'used' => used,
      'limit' => limit,
      'remaining' => remaining,
      'unit' => unit,
      'window' => window,
      'resetsAt' => resets_at,
      'status' => status,
      '_meta' => meta
    }.compact
  end
end
