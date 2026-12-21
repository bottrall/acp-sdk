# frozen_string_literal: true

require 'test_helper'

describe ACP::ClientConnection::StatusUpdates do
  before do
    @log = []
    @logger = FakeLogger.new
  end

  def status_params(state = 'authenticated')
    { 'state' => state }
  end

  def status_handler
    log = @log
    ->(notification) { log << [notification.class, notification.state] }
  end

  def updates(handler = status_handler)
    ACP::ClientConnection::StatusUpdates.new(rpc_method: 'auth/status_update', handler:, logger: @logger) do |params|
      ACP::Types.parse(ACP::Types::AuthStatusUpdateNotification, params)
    end
  end

  def decided(advertised)
    updates.tap { |served| served.advertised = advertised }
  end

  def deliver(served, params)
    served.notifications.fetch('auth/status_update').call(params)
  end

  describe '#notifications' do
    it 'is empty without a handler' do
      assert_empty updates(nil).notifications
    end

    it 'holds the notification back from the handler until the client learns whether the agent advertised it' do
      deliver(updates, status_params)

      assert_empty @log
    end

    it 'drops the notification when the agent did not advertise it, since it has no reply to carry a refusal' do
      deliver(decided(false), status_params)

      assert_empty @log
    end

    it 'logs and drops a malformed notification, naming its method' do
      deliver(decided(true), {})
      error = ACP::Types.parse(ACP::Types::AuthStatusUpdateNotification, {})

      assert_equal([[[:warn, "dropped malformed auth/status_update: #{error.message}"]], []], [@logger.drain, @log])
    end

    it 'parses the notification for the handler once the agent advertised the capability' do
      deliver(decided(true), status_params)

      assert_equal [[ACP::Types::AuthStatusUpdateNotification, 'authenticated']], @log
    end
  end

  describe '#advertised=' do
    it 'drops the held notification when the agent did not advertise the capability' do
      served = updates
      deliver(served, status_params)
      served.advertised = false

      assert_empty @log
    end

    it 'hands the handler the latest held one, because agents may send one as soon as initialize is answered' do
      served = updates
      deliver(served, status_params('unknown'))
      deliver(served, status_params('authenticated'))
      served.advertised = true

      assert_equal [[ACP::Types::AuthStatusUpdateNotification, 'authenticated']], @log
    end
  end
end
