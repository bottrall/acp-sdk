# frozen_string_literal: true

require 'minitest/autorun'
require 'minitest/spec'
require 'json'
require 'acp/sdk'
require 'support/assert_raises_with_message'
require 'support/test_order'
require 'support/test_order_reporter'

SCHEMA_METHODS = %w[meta.json meta.unstable.json]
                 .map { |file| JSON.parse(File.read(File.expand_path("../schema/#{file}", __dir__))) }
                 .flat_map { |meta| meta.select { |_, methods| methods.is_a?(Hash) }.to_a }
                 .group_by(&:first)
                 .transform_values { |sections| sections.flat_map { |_, methods| methods.values }.uniq }
                 .freeze

unless (SCHEMA_METHODS.keys - %w[agentMethods clientMethods protocolMethods proxyMethods]).empty?
  raise "schema/meta*.json adds a section; cover it in the connection or transport tests: #{SCHEMA_METHODS.keys}"
end

class FakeLogger
  def initialize
    @events = Thread::Queue.new
  end

  def warn(message)
    @events << [:warn, message]
  end

  def error(message)
    @events << [:error, message]
  end

  def pop(timeout = 2)
    @events.pop(timeout:)
  end

  def drain
    events = []
    events << @events.pop(true) until @events.empty?
    events
  rescue ThreadError
    events
  end
end

module RaisedError
  def raised(klass)
    yield
    nil
  rescue klass => e
    e
  end
end

Minitest::Test.include(RaisedError)
Minitest.register_plugin(TestOrder) if ENV.key?('TEST_ORDER_REPORT')
