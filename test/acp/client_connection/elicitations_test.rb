# frozen_string_literal: true

require 'test_helper'

describe ACP::ClientConnection::Elicitations do
  let(:handler) do
    Class.new do
      attr_reader :completions

      def initialize
        @completions = []
      end

      def complete_elicitation(notification)
        @completions << notification
      end
    end.new
  end

  describe '#complete' do
    it 'logs and drops a malformed completion' do
      logger = FakeLogger.new
      elicitations = ACP::ClientConnection::Elicitations.new(handler:, logger:)
      elicitations.complete({})
      error = ACP::Types.parse(ACP::Types::CompleteElicitationNotification, {})

      assert_equal(
        [[[:warn, "dropped malformed elicitation/complete: #{error.message}"]], []],
        [logger.drain, handler.completions]
      )
    end

    it 'delivers the completion of a registered id to the handler once, since the spec ignores a repeated one' do
      elicitations = ACP::ClientConnection::Elicitations.new(handler:, logger: FakeLogger.new)
      elicitations.register('e1')
      2.times { elicitations.complete('elicitationId' => 'e1') }

      assert_equal %w[e1], handler.completions.map(&:elicitation_id)
    end

    it 'ignores the completion of an unregistered id, as the spec requires' do
      elicitations = ACP::ClientConnection::Elicitations.new(handler:, logger: FakeLogger.new)
      elicitations.register('e1')
      elicitations.complete('elicitationId' => 'e2')

      assert_empty handler.completions
    end

    it 'drops the completion of a registered id when there is no handler' do
      logger = FakeLogger.new
      elicitations = ACP::ClientConnection::Elicitations.new(handler: nil, logger:)
      elicitations.register('e1')
      elicitations.complete('elicitationId' => 'e1')

      assert_empty logger.drain
    end

    it 'drops the completion of a registered id when the handler serves no completions' do
      logger = FakeLogger.new
      elicitations = ACP::ClientConnection::Elicitations.new(handler: Object.new, logger:)
      elicitations.register('e1')
      elicitations.complete('elicitationId' => 'e1')

      assert_empty logger.drain
    end
  end
end
