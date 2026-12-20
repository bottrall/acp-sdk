# frozen_string_literal: true

class ACP::Types::Unstable::MessageMcpResponse::Result
  # @dynamic result
  attr_reader :result #: untyped

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs result: untyped
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(result:, meta: nil)
    @result = result
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::MessageMcpResponse::Result
  def self.from_h(hash)
    new(result: ACP::Types::Check.key(hash, 'result'), meta: hash['_meta'])
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { '_meta' => meta }.compact.merge('result' => result)
  end
end
