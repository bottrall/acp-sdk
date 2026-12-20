# frozen_string_literal: true

class ACP::Types::Unstable::SessionStatusResponse
  # @dynamic status
  attr_reader :status #: String

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs status: String
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(status:, meta: nil)
    @status = status
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::SessionStatusResponse
  def self.from_h(hash)
    new(status: ACP::Types::Check.key(hash, 'status'), meta: hash['_meta'])
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'status' => status, '_meta' => meta }.compact
  end
end
