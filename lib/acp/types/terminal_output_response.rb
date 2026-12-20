# frozen_string_literal: true

class ACP::Types::TerminalOutputResponse
  # @dynamic output
  attr_reader :output #: String

  # @dynamic truncated
  attr_reader :truncated #: bool

  # @dynamic exit_status
  attr_reader :exit_status #: ACP::Types::TerminalExitStatus?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs output: String
  # @rbs truncated: bool
  # @rbs exit_status: ACP::Types::TerminalExitStatus?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(output:, truncated:, exit_status: nil, meta: nil)
    @output = output
    @truncated = truncated
    @exit_status = exit_status
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::TerminalOutputResponse
  def self.from_h(hash)
    new(
      output: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'output'), 'output'),
      truncated: ACP::Types::Check.boolean(ACP::Types::Check.key(hash, 'truncated'), 'truncated'),
      exit_status: ACP::Types::Check.object(
        hash['exitStatus'],
        'exitStatus',
        ACP::Types::TerminalExitStatus,
        allow_nil: true
      ),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'output' => output, 'truncated' => truncated, 'exitStatus' => exit_status&.to_h, '_meta' => meta }.compact
  end
end
