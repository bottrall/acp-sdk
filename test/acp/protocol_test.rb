# frozen_string_literal: true

require 'test_helper'
require 'acp/types/unstable'
require 'open3'

describe ACP::Protocol do
  describe '#advertised?' do
    path = %i[agent_capabilities load_session].freeze

    def initialize_response(agent_capabilities = nil)
      ACP::Types::InitializeResponse.new(protocol_version: 1, agent_capabilities:)
    end

    def loading(load_session) = initialize_response(ACP::Types::AgentCapabilities.new(load_session:))

    it 'is true when the path leads to a truthy value' do
      assert_same true, ACP::Protocol.advertised?(loading(false), %i[agent_capabilities])
    end

    it 'is false when the path leads to nil or false' do
      answers = [nil, false].map { |flag| ACP::Protocol.advertised?(loading(flag), path) }

      assert_equal [false, false], answers
    end

    it 'is false when a node along the path lacks the reader' do
      assert_same false, ACP::Protocol.advertised?(loading(true), %i[protocol_version load_session])
    end

    it 'is false when a node along the path is nil' do
      assert_same false, ACP::Protocol.advertised?(initialize_response, path)
    end
  end

  describe '#mcp_acp_advertised?' do
    it 'is false when the unstable types are not loaded' do
      out, _err = Open3.capture3('bundle', 'exec', 'ruby', '-I', 'lib', '-e', <<~RUBY)
        require 'acp/sdk'
        print ACP::Protocol.mcp_acp_advertised?('mcpCapabilities' => { 'acp' => true })
      RUBY

      assert_equal 'false', out
    end

    it 'reads acp off typed unstable capabilities' do
      capabilities = ACP::Types::Unstable::AgentCapabilities.new(
        mcp_capabilities: ACP::Types::Unstable::McpCapabilities.new(acp: true)
      )

      assert ACP::Protocol.mcp_acp_advertised?(capabilities)
    end

    it 'is false when the typed capabilities carry no mcp capabilities' do
      refute ACP::Protocol.mcp_acp_advertised?(ACP::Types::Unstable::AgentCapabilities.new)
    end

    it 'is false for stable typed capabilities, whose mcp capabilities are not the unstable type' do
      capabilities = ACP::Types::AgentCapabilities.new(mcp_capabilities: ACP::Types::McpCapabilities.new)

      refute ACP::Protocol.mcp_acp_advertised?(capabilities)
    end

    it 'is false when the typed mcp capabilities do not advertise acp' do
      capabilities = ACP::Types::Unstable::AgentCapabilities.new(
        mcp_capabilities: ACP::Types::Unstable::McpCapabilities.new(acp: false)
      )

      refute ACP::Protocol.mcp_acp_advertised?(capabilities)
    end

    it 're-parses a raw capabilities hash' do
      assert ACP::Protocol.mcp_acp_advertised?('mcpCapabilities' => { 'acp' => true })
    end

    it 'ignores a malformed unrelated capability beside the raw mcpCapabilities' do
      assert ACP::Protocol.mcp_acp_advertised?('mcpCapabilities' => { 'acp' => true }, 'positionEncoding' => 'utf-7')
    end

    it 'is false when the raw capabilities hash carries no mcpCapabilities' do
      refute ACP::Protocol.mcp_acp_advertised?({})
    end

    it 'is false when the raw mcpCapabilities leaves acp out' do
      refute ACP::Protocol.mcp_acp_advertised?('mcpCapabilities' => {})
    end

    it 'is false when the raw mcpCapabilities sets acp to false' do
      refute ACP::Protocol.mcp_acp_advertised?('mcpCapabilities' => { 'acp' => false })
    end

    it 'is false when the raw mcpCapabilities is not an object' do
      refute ACP::Protocol.mcp_acp_advertised?('mcpCapabilities' => 'nope')
    end

    it 'is false when the raw mcpCapabilities is malformed' do
      refute ACP::Protocol.mcp_acp_advertised?('mcpCapabilities' => { 'acp' => 'yes' })
    end

    it 'is false when the raw capabilities are not a hash' do
      [42, nil].each { |raw| refute ACP::Protocol.mcp_acp_advertised?(raw) }
    end
  end

  describe '#auth_status_advertised?' do
    it 'is false when the unstable types are not loaded' do
      out, _err = Open3.capture3('bundle', 'exec', 'ruby', '-I', 'lib', '-e', <<~RUBY)
        require 'acp/sdk'
        print ACP::Protocol.auth_status_advertised?('auth' => { 'status' => {} })
      RUBY

      assert_equal 'false', out
    end

    it 'is false when the raw capabilities carry no auth capabilities' do
      refute ACP::Protocol.auth_status_advertised?({})
    end

    it 'is false when the raw auth capabilities are malformed' do
      refute ACP::Protocol.auth_status_advertised?('auth' => 'nope')
    end

    it 'is false when the raw auth status is malformed' do
      refute ACP::Protocol.auth_status_advertised?('auth' => { 'status' => true })
    end

    it 'is false when the raw auth capabilities leave status out' do
      refute ACP::Protocol.auth_status_advertised?('auth' => { 'logout' => {} })
    end

    it 'is true when the raw auth capabilities carry status' do
      assert ACP::Protocol.auth_status_advertised?('auth' => { 'status' => {} })
    end

    it 'ignores a malformed unrelated capability beside the raw auth capabilities' do
      assert ACP::Protocol.auth_status_advertised?('auth' => { 'status' => {} }, 'positionEncoding' => 'utf-7')
    end
  end

  describe '#unstable_client_capabilities' do
    it 'is nil when the unstable types are not loaded' do
      out, _err = Open3.capture3('bundle', 'exec', 'ruby', '-I', 'lib', '-e', <<~RUBY)
        require 'acp/sdk'
        print ACP::Protocol.unstable_client_capabilities('session' => { 'cursors' => {} }).inspect
      RUBY

      assert_equal 'nil', out
    end

    it 're-parses the raw session capabilities with the unstable type' do
      capabilities = ACP::Protocol.unstable_client_capabilities('session' => { 'cursors' => {} })

      assert_equal({ 'cursors' => {} }, capabilities.session.to_h)
    end

    it 'ignores a malformed unrelated capability beside the raw session capabilities' do
      capabilities = ACP::Protocol.unstable_client_capabilities('session' => { 'cursors' => {} }, 'elicitation' => 'no')

      assert_equal({ 'session' => { 'cursors' => {} } }, capabilities.to_h)
    end

    it 'carries no session capabilities when the raw capabilities have none' do
      assert_nil ACP::Protocol.unstable_client_capabilities({}).session
    end

    it 'is nil when the raw session capabilities are malformed' do
      assert_nil ACP::Protocol.unstable_client_capabilities('session' => { 'promptSuggestions' => 'yes' })
    end
  end
end
