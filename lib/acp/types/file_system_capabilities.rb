# frozen_string_literal: true

class ACP::Types::FileSystemCapabilities
  # @dynamic read_text_file
  attr_reader :read_text_file #: bool?

  # @dynamic write_text_file
  attr_reader :write_text_file #: bool?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs read_text_file: bool?
  # @rbs write_text_file: bool?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(read_text_file: nil, write_text_file: nil, meta: nil)
    @read_text_file = read_text_file
    @write_text_file = write_text_file
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::FileSystemCapabilities
  def self.from_h(hash)
    new(
      read_text_file: ACP::Types::Check.boolean(hash['readTextFile'], 'readTextFile', allow_nil: true),
      write_text_file: ACP::Types::Check.boolean(hash['writeTextFile'], 'writeTextFile', allow_nil: true),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'readTextFile' => read_text_file, 'writeTextFile' => write_text_file, '_meta' => meta }.compact
  end
end
