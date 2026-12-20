# frozen_string_literal: true

class ACP::Types::AvailableCommand
  # @dynamic name
  attr_reader :name #: String

  # @dynamic description
  attr_reader :description #: String

  # @dynamic input
  attr_reader :input #: ACP::Types::AvailableCommandInput::t?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs name: String
  # @rbs description: String
  # @rbs input: ACP::Types::AvailableCommandInput::t?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(name:, description:, input: nil, meta: nil)
    @name = name
    @description = description
    @input = input
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::AvailableCommand
  def self.from_h(hash)
    new(
      name: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'name'), 'name'),
      description: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'description'), 'description'),
      input: ACP::Types::Check.object(hash['input'], 'input', ACP::Types::AvailableCommandInput, allow_nil: true),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'name' => name, 'description' => description, 'input' => input&.to_h, '_meta' => meta }.compact
  end
end
