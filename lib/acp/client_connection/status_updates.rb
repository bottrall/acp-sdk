# frozen_string_literal: true

# @rbs generic T < Object
class ACP::ClientConnection::StatusUpdates
  # @rbs @rpc_method: String
  # @rbs @handler: (^(T) -> void)?
  # @rbs @logger: ACP::Transport::_Logger
  # @rbs @parse: ^(untyped) -> (T | ACP::Types::ParseError)
  # @rbs @advertised: bool

  # @dynamic advertised=
  attr_writer :advertised #: bool

  # @rbs rpc_method: String
  # @rbs handler: (^(T) -> void)?
  # @rbs logger: ACP::Transport::_Logger
  # @rbs &parse: (untyped) -> (T | ACP::Types::ParseError)
  # @rbs return: void
  def initialize(rpc_method:, handler:, logger:, &parse)
    @rpc_method = rpc_method
    @handler = handler
    @logger = logger
    @parse = parse
    @advertised = false
  end

  # @rbs return: Hash[String, ^(untyped) -> void]
  def notifications
    handler = @handler
    return {} unless handler

    { @rpc_method => ->(params) { update(handler, params) } }
  end

  private

  # @rbs handler: ^(T) -> void
  # @rbs params: untyped
  # @rbs return: void
  def update(handler, params)
    return unless @advertised

    notification = @parse.call(params)
    if notification.is_a?(ACP::Types::ParseError)
      @logger.warn("dropped malformed #{@rpc_method}: #{notification.message}")
    else
      handler.call(notification)
    end
  end
end
