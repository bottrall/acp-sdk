# frozen_string_literal: true

require 'test_helper'

describe ACP::AgentConnection::OptionalRoute do
  loading = lambda do |load_session|
    ACP::Types::InitializeResponse.new(
      protocol_version: 1,
      agent_capabilities: ACP::Types::AgentCapabilities.new(load_session:)
    )
  end

  build = lambda { |path, **options, &handle|
    ACP::AgentConnection::OptionalRoute.new(
      rpc_method: 'thing/do', type: ACP::Types::LogoutRequest, agent_method: :do_thing, path:, **options, &handle
    )
  }

  describe '#initialize' do
    it 'exposes what it was built with' do
      handle = ->(_agent, _request) {}
      route = build.call(%i[agent_capabilities load_session], &handle)

      assert_equal(
        ['thing/do', ACP::Types::LogoutRequest, :do_thing, %i[agent_capabilities load_session], handle],
        [route.rpc_method, route.type, route.agent_method, route.path, route.handle]
      )
    end

    it 'is frozen, including its path' do
      route = build.call(%i[agent_capabilities load_session])

      assert_equal [true, true], [route.frozen?, route.path.frozen?]
    end

    it 'leaves the path it was given unfrozen' do
      path = %i[capabilities flag]
      build.call(path)

      refute_predicate path, :frozen?
    end

    it 'keeps a nil path for a per-session method' do
      assert_nil build.call(nil).path
    end

    it 'is a session setup route only when built as one' do
      assert_equal [false, true], [build.call(nil).session_setup, build.call(nil, session_setup: true).session_setup]
    end
  end

  describe '#advertised?' do
    it 'is false for a per-session method, which initialize never advertises' do
      response = loading.call(true)

      assert_same false, build.call(nil).advertised?(response)
    end

    it 'follows its path through the initialize response' do
      answers = [true, false].map do |flag|
        build.call(%i[agent_capabilities load_session]).advertised?(loading.call(flag))
      end

      assert_equal [true, false], answers
    end
  end

  describe '#routed?' do
    defining = Object.new
    def defining.do_thing(_request); end

    it 'follows the advertisement when there is a path, whatever the agent defines' do
      advertised = loading.call(true)
      unadvertised = loading.call(false)
      route = build.call(%i[agent_capabilities load_session])

      assert_equal [true, false], [route.routed?(advertised, Object.new), route.routed?(unadvertised, defining)]
    end

    it 'follows whether the agent defines a per-session method, which sessions offer rather than initialize' do
      response = ACP::Types::InitializeResponse.new(protocol_version: 1)
      route = build.call(nil)

      assert_equal [true, false], [route.routed?(response, defining), route.routed?(response, Object.new)]
    end
  end
end
