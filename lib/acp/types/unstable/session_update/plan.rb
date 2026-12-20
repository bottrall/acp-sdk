# frozen_string_literal: true

class ACP::Types::Unstable::SessionUpdate::Plan
  # @dynamic entries
  attr_reader :entries #: Array[ACP::Types::PlanEntry]

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs entries: Array[ACP::Types::PlanEntry]
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(entries:, meta: nil)
    @entries = entries
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::SessionUpdate::Plan
  def self.from_h(hash)
    entries = ACP::Types::Check.array(ACP::Types::Check.key(hash, 'entries'), 'entries') do |item, path|
      ACP::Types::Check.object(item, path, ACP::Types::PlanEntry)
    end
    new(entries:, meta: hash['_meta'])
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'sessionUpdate' => 'plan', 'entries' => entries.map(&:to_h), '_meta' => meta }.compact
  end
end
