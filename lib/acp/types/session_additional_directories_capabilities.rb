# frozen_string_literal: true

class ACP::Types::SessionAdditionalDirectoriesCapabilities
  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(meta: nil)
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::SessionAdditionalDirectoriesCapabilities
  def self.from_h(hash)
    new(meta: hash['_meta'])
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { '_meta' => meta }.compact
  end
end
