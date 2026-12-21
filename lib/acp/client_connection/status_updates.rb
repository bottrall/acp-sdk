# frozen_string_literal: true

# @rbs generic T < Object
class ACP::ClientConnection::StatusUpdates
  # @rbs @rpc_method: String
  # @rbs @handler: (^(T) -> void)?
  # @rbs @logger: ACP::Transport::_Logger
  # @rbs @parse: ^(untyped) -> (T | ACP::Types::ParseError)
  # @rbs @advertised: bool?
  # @rbs @held: Array[^() -> void]
  # @rbs @lock: Thread::Mutex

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
    @advertised = nil
    @held = []
    @lock = Thread::Mutex.new
  end

  # @rbs return: Hash[String, ^(untyped) -> void]
  def notifications
    handler = @handler
    return {} unless handler

    { @rpc_method => ->(params) { update(handler, params) } }
  end

  # @rbs advertised: bool
  # @rbs return: void
  def advertised=(advertised)
    @lock.synchronize do
      @advertised = advertised
      held = @held
      @held = []
      held.each(&:call) if advertised
    end
  end

  private

  # @rbs handler: ^(T) -> void
  # @rbs params: untyped
  # @rbs return: void
  def update(handler, params)
    @lock.synchronize do
      case @advertised
      when nil then @held = [-> { deliver(handler, params) }]
      when true then deliver(handler, params)
      end
    end
  end

  # @rbs handler: ^(T) -> void
  # @rbs params: untyped
  # @rbs return: void
  def deliver(handler, params)
    notification = @parse.call(params)
    if notification.is_a?(ACP::Types::ParseError)
      @logger.warn("dropped malformed #{@rpc_method}: #{notification.message}")
    else
      handler.call(notification)
    end
  end
end
