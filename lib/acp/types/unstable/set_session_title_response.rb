# frozen_string_literal: true

class ACP::Types::Unstable::SetSessionTitleResponse
  # @dynamic title
  attr_reader :title #: String

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs title: String
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(title:, meta: nil)
    @title = title
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::SetSessionTitleResponse
  def self.from_h(hash)
    new(title: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'title'), 'title'), meta: hash['_meta'])
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'title' => title, '_meta' => meta }.compact
  end
end
