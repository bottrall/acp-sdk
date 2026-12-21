# frozen_string_literal: true

require 'test_helper'

describe ACP::ClientConnection::StatusUpdates do
  before do
    @log = []
    @logger = FakeLogger.new
  end

  def status_params
    { 'state' => 'authenticated' }
  end

  def status_handler
    log = @log
    ->(notification) { log << [:auth_status_update, notification.class] }
  end

  def updates(handler = status_handler)
    ACP::ClientConnection::StatusUpdates.new(rpc_method: 'auth/status_update', handler:, logger: @logger) do |params|
      ACP::Types.parse(ACP::Types::AuthStatusUpdateNotification, params)
    end
  end

  def advertised
    updates.tap { |served| served.advertised = true }
  end

  def deliver(served, params)
    served.notifications.fetch('auth/status_update').call(params)
  end

  describe '#notifications' do
    it 'is empty without a handler' do
      assert_empty updates(nil).notifications
    end

    it 'drops the notification until the agent advertises the capability, since it has no reply to carry a refusal' do
      deliver(updates, status_params)

      assert_empty @log
    end

    it 'logs and drops a malformed notification, naming its method' do
      deliver(advertised, {})
      error = ACP::Types.parse(ACP::Types::AuthStatusUpdateNotification, {})

      assert_equal([[[:warn, "dropped malformed auth/status_update: #{error.message}"]], []], [@logger.drain, @log])
    end

    it 'parses the notification for the handler once the agent advertises the capability' do
      deliver(advertised, status_params)

      assert_equal [[:auth_status_update, ACP::Types::AuthStatusUpdateNotification]], @log
    end
  end
end
