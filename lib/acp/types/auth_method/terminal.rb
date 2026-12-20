# frozen_string_literal: true

class ACP::Types::AuthMethod::Terminal
  # @dynamic id
  attr_reader :id #: String

  # @dynamic name
  attr_reader :name #: String

  # @dynamic description
  attr_reader :description #: String?

  # @dynamic args
  attr_reader :args #: Array[String]?

  # @dynamic env
  attr_reader :env #: Hash[String, String]?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs id: String
  # @rbs name: String
  # @rbs description: String?
  # @rbs args: Array[String]?
  # @rbs env: Hash[String, String]?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(id:, name:, description: nil, args: nil, env: nil, meta: nil)
    @id = id
    @name = name
    @description = description
    @args = args
    @env = env
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::AuthMethod::Terminal
  def self.from_h(hash)
    args = ACP::Types::Check.array(hash['args'], 'args', allow_nil: true) do |item, path|
      ACP::Types::Check.string(item, path)
    end
    env = ACP::Types::Check.hash(hash['env'], 'env', allow_nil: true) do |value, path|
      ACP::Types::Check.string(value, path)
    end
    new(
      id: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'id'), 'id'),
      name: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'name'), 'name'),
      description: ACP::Types::Check.string(hash['description'], 'description', allow_nil: true),
      args:,
      env:,
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    {
      'type' => 'terminal',
      'id' => id,
      'name' => name,
      'description' => description,
      'args' => args,
      'env' => env,
      '_meta' => meta
    }.compact
  end
end
