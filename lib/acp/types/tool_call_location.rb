# frozen_string_literal: true

class ACP::Types::ToolCallLocation
  # @dynamic path
  attr_reader :path #: String

  # @dynamic line
  attr_reader :line #: Integer?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs path: String
  # @rbs line: Integer?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(path:, line: nil, meta: nil)
    @path = path
    @line = line
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::ToolCallLocation
  def self.from_h(hash)
    new(
      path: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'path'), 'path'),
      line: ACP::Types::Check.integer(hash['line'], 'line', min: 0, allow_nil: true),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'path' => path, 'line' => line, '_meta' => meta }.compact
  end
end
