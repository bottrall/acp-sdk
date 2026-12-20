# frozen_string_literal: true

class ACP::Types::Unstable::AuthStatusUpdateNotification
  # @dynamic state
  attr_reader :state #: String

  # @dynamic accounts
  attr_reader :accounts #: Array[ACP::Types::Unstable::AuthAccount]?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs state: String
  # @rbs accounts: Array[ACP::Types::Unstable::AuthAccount]?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(state:, accounts: nil, meta: nil)
    @state = state
    @accounts = accounts
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::AuthStatusUpdateNotification
  def self.from_h(hash)
    accounts = ACP::Types::Check.array(hash['accounts'], 'accounts', allow_nil: true) do |item, path|
      ACP::Types::Check.object(item, path, ACP::Types::Unstable::AuthAccount)
    end
    new(state: ACP::Types::Check.key(hash, 'state'), accounts:, meta: hash['_meta'])
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'state' => state, 'accounts' => accounts&.map(&:to_h), '_meta' => meta }.compact
  end
end
