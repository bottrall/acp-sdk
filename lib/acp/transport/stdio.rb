# frozen_string_literal: true

require 'json'

class ACP::Transport::Stdio
  # @rbs @input: _Reader
  # @rbs @output: _Writer
  # @rbs @write_lock: Thread::Mutex
  # @rbs @lock: Thread::Mutex
  # @rbs @pending: Hash[untyped, Thread::Queue]
  # @rbs @serving: Hash[Thread, ACP::Transport::Stdio::Serving]
  # @rbs @next_id: Integer
  # @rbs @closed: bool
  # @rbs @logger: ACP::Transport::_Logger

  CONNECTION_CLOSED = ACP::RequestError::CONNECTION_CLOSED #: ACP::RequestError
  CANCEL_REQUEST = '$/cancel_request'

  Serving = Data.define(
    :id, #: untyped
    :cancellation #: ACP::Transport::Cancellation
  )

  # @rbs input: _Reader
  # @rbs output: _Writer
  # @rbs logger: ACP::Transport::_Logger
  # @rbs return: void
  def initialize(input:, output:, logger: ACP::Transport::StderrLogger.new)
    @input = input
    @output = output
    @write_lock = Mutex.new
    @lock = Mutex.new
    @pending = {}
    @serving = {}
    @next_id = 0
    @closed = false
    @logger = logger
  end

  # @rbs requests: Hash[String, _Handler]
  # @rbs notifications: Hash[String, _NotificationHandler]
  # @rbs return: Thread
  def start(requests: {}, notifications: {})
    Thread.new do
      # `String#strip` can raise on invalid UTF-8, so strip a binary copy: https://bugs.ruby-lang.org/issues/18931
      @input.each_line { |line| receive(line, requests, notifications) unless line.b.strip.empty? }
    ensure
      close
    end
  end

  # @rbs method: String
  # @rbs params: untyped
  # @rbs return: untyped
  def request(method, params = nil)
    queue = Thread::Queue.new
    id = register(queue)
    return CONNECTION_CLOSED unless id

    write({ 'jsonrpc' => '2.0', 'id' => id, 'method' => method, 'params' => params }.compact)
    result = queue.pop
    queue.closed? ? CONNECTION_CLOSED : result
  end

  # @rbs method: String
  # @rbs params: untyped
  # @rbs return: void
  def notify(method, params = nil)
    write({ 'jsonrpc' => '2.0', 'method' => method, 'params' => params }.compact)
  end

  # @rbs id: untyped
  # @rbs return: void
  def cancel(id)
    pending = @lock.synchronize { @pending.key?(id) }
    notify(CANCEL_REQUEST, { 'requestId' => id }) if pending
  end

  # @rbs return: void
  def cancel_requests
    @lock.synchronize { @pending.keys }.each { |id| cancel(id) }
  end

  # @rbs return: ACP::Transport::Cancellation?
  def cancellation
    ACP::Transport::Cancellation.current
  end

  # @rbs return: Array[untyped]
  def serving_ids
    @lock.synchronize { @serving.each_value.map(&:id) }
  end

  # @rbs return: void
  def drain
    @lock.synchronize { @serving.keys }.each(&:join)
  end

  private

  # @rbs line: String
  # @rbs requests: Hash[String, _Handler]
  # @rbs notifications: Hash[String, _NotificationHandler]
  # @rbs return: void
  def receive(line, requests, notifications)
    message = parse(line)
    case message
    when ACP::RequestError then reply(nil, message)
    else route(message, requests, notifications)
    end
  end

  # @rbs message: Hash[String, untyped]
  # @rbs requests: Hash[String, _Handler]
  # @rbs notifications: Hash[String, _NotificationHandler]
  # @rbs return: void
  def route(message, requests, notifications)
    method = message['method']
    error = message['error']
    if method == CANCEL_REQUEST && !message.key?('id')
      cancel_request(message['params'])
    elsif method.is_a?(String) && message.key?('id')
      serve(requests[method], message['id'], message['params'], method)
    elsif method.is_a?(String)
      handler = notifications[method]
      quietly('notification handler') { handler.call(message['params']) } if handler
    elsif message.key?('result')
      settle(message['id'], message['result'])
    elsif error.is_a?(Hash) && error['code'].is_a?(Integer) && error['message'].is_a?(String)
      code, text, data = error.values_at('code', 'message', 'data')
      settle(message['id'], ACP::RequestError.new(code:, message: text, data:))
    elsif message.key?('method')
      reply(detectable_id(message), ACP::RequestError.invalid_request)
    elsif !settle(message['id'], ACP::RequestError.invalid_response(message))
      @logger.warn('dropped malformed response: no pending request for its id')
    end
  end

  # @rbs message: Hash[String, untyped]
  # @rbs return: untyped
  def detectable_id(message)
    id = message['id']
    id.is_a?(String) || id.is_a?(Numeric) ? id : nil
  end

  # @rbs line: String
  # @rbs return: Hash[String, untyped] | ACP::RequestError
  def parse(line)
    return ACP::RequestError.parse_error unless line.valid_encoding?

    message = JSON.parse(line)
    message.is_a?(Hash) ? message : ACP::RequestError.invalid_request
  rescue JSON::ParserError
    ACP::RequestError.parse_error
  end

  # @rbs handler: _Handler?
  # @rbs id: untyped
  # @rbs params: untyped
  # @rbs method: String
  # @rbs return: void
  def serve(handler, id, params, method)
    cancellation = ACP::Transport::Cancellation.new
    @lock.synchronize do
      @serving[Thread.new { answer(handler, id, params, method, cancellation) }] = Serving.new(id:, cancellation:)
    end
  end

  # @rbs handler: _Handler?
  # @rbs id: untyped
  # @rbs params: untyped
  # @rbs method: String
  # @rbs cancellation: ACP::Transport::Cancellation
  # @rbs return: void
  def answer(handler, id, params, method, cancellation)
    ACP::Transport::Cancellation.current = cancellation
    outcome = handler ? invoke(handler, params) : ACP::RequestError.method_not_found(method)
    case outcome
    when ACP::Transport::Reply
      reply(id, outcome.result)
      quietly('reply after callback', &outcome.after)
    else reply(id, outcome)
    end
  ensure
    @lock.synchronize { @serving.delete(Thread.current) }
  end

  # @rbs params: untyped
  # @rbs return: void
  def cancel_request(params)
    id = params.is_a?(Hash) ? params['requestId'] : nil
    unless id.is_a?(String) || id.is_a?(Integer)
      return @logger.warn('dropped malformed $/cancel_request: missing requestId')
    end

    cancellations = @lock.synchronize do
      @serving.each_value.filter_map { |entry| entry.cancellation if entry.id == id }
    end
    cancellations.each(&:cancel)
  end

  # @rbs label: String
  # @rbs &: () -> void
  # @rbs return: void
  def quietly(label)
    yield
  rescue StandardError => e
    @logger.error("#{label} raised #{e.class}: #{e.message}")
  end

  # @rbs handler: _Handler
  # @rbs params: untyped
  # @rbs return: (ACP::Transport::_Response | ACP::RequestError | ACP::Transport::Reply)
  def invoke(handler, params)
    handler.call(params)
  rescue StandardError => e
    @logger.error("request handler raised #{e.class}: #{e.message}")
    ACP::RequestError.internal_error
  end

  # @rbs id: untyped
  # @rbs outcome: (ACP::Transport::_Response | ACP::RequestError)
  # @rbs return: void
  def reply(id, outcome)
    payload = case outcome
              when ACP::RequestError then { 'error' => outcome.to_h }
              else { 'result' => outcome.to_h }
              end
    write({ 'jsonrpc' => '2.0', 'id' => id }.merge(payload))
  end

  # @rbs queue: Thread::Queue
  # @rbs return: Integer?
  def register(queue)
    @lock.synchronize do
      next if @closed

      id = @next_id += 1
      @pending[id] = queue
      id
    end
  end

  # @rbs id: untyped
  # @rbs result: untyped
  # @rbs return: Thread::Queue?
  def settle(id, result)
    @lock.synchronize { @pending.delete(id) }&.tap { |queue| queue.push(result) }
  end

  # @rbs return: void
  def close
    @lock.synchronize do
      @closed = true
      @pending.each_value(&:close)
      @pending.clear
    end
  end

  # @rbs message: Hash[String, untyped]
  # @rbs return: void
  def write(message)
    line = "#{JSON.generate(message)}\n"
    @write_lock.synchronize do
      @output.write(line)
      @output.flush
    end
  rescue Errno::EPIPE, IOError => e
    @logger.warn("write to closed peer: #{e.class}: #{e.message}")
  end
end
