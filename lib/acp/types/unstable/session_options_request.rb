# frozen_string_literal: true

class ACP::Types::Unstable::SessionOptionsRequest
  # @dynamic cwd
  attr_reader :cwd #: String

  # @dynamic additional_directories
  attr_reader :additional_directories #: Array[String]?

  # @dynamic session_id
  attr_reader :session_id #: String?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs cwd: String
  # @rbs additional_directories: Array[String]?
  # @rbs session_id: String?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(cwd:, additional_directories: nil, session_id: nil, meta: nil)
    @cwd = cwd
    @additional_directories = additional_directories
    @session_id = session_id
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::SessionOptionsRequest
  def self.from_h(hash)
    additional_directories = ACP::Types::Check.array(
      hash['additionalDirectories'],
      'additionalDirectories',
      allow_nil: true
    ) do |item, path|
      ACP::Types::Check.string(item, path)
    end
    new(
      cwd: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'cwd'), 'cwd'),
      additional_directories:,
      session_id: ACP::Types::Check.string(hash['sessionId'], 'sessionId', allow_nil: true),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    {
      'cwd' => cwd,
      'additionalDirectories' => additional_directories,
      'sessionId' => session_id,
      '_meta' => meta
    }.compact
  end
end
