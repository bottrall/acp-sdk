# frozen_string_literal: true

class ACP::Types::Unstable::ProxySuccessorNotification
  # @dynamic method
  attr_reader :method #: String

  # @dynamic params
  attr_reader :params #: untyped

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs method: String
  # @rbs params: untyped
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(method:, params: nil, meta: nil)
    @method = method
    @params = params
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::ProxySuccessorNotification
  def self.from_h(hash)
    new(
      method: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'method'), 'method'),
      params: hash['params'],
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'method' => method, 'params' => params, '_meta' => meta }.compact
  end
end
