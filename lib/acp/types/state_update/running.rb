# frozen_string_literal: true

class ACP::Types::StateUpdate::Running
  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(meta: nil)
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::StateUpdate::Running
  def self.from_h(hash)
    new(meta: hash['_meta'])
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'state' => 'running', '_meta' => meta }.compact
  end
end
