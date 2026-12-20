# frozen_string_literal: true

class ACP::Types::CancelRequestNotification
  # @dynamic request_id
  attr_reader :request_id #: nil | Integer | String

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs request_id: nil | Integer | String
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(request_id:, meta: nil)
    @request_id = request_id
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::CancelRequestNotification
  def self.from_h(hash)
    new(
      request_id: ACP::Types::Check.one_of(
        ACP::Types::Check.key(hash, 'requestId'),
        'requestId',
        [Integer, String],
        allow_nil: true
      ),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { '_meta' => meta }.compact.merge('requestId' => request_id)
  end
end
