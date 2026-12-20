# frozen_string_literal: true

class ACP::Types::Unstable::SessionConfigOption::Kind::Select
  # @dynamic current_value
  attr_reader :current_value #: String

  # @dynamic options
  attr_reader :options #: ACP::Types::SessionConfigSelectOptions::t

  # @rbs current_value: String
  # @rbs options: ACP::Types::SessionConfigSelectOptions::t
  # @rbs return: void
  def initialize(current_value:, options:)
    @current_value = current_value
    @options = options
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::SessionConfigOption::Kind::Select
  def self.from_h(hash)
    new(
      current_value: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'currentValue'), 'currentValue'),
      options: ACP::Types::Check.objects(
        ACP::Types::Check.key(hash, 'options'),
        'options',
        ACP::Types::SessionConfigSelectOptions
      )
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'type' => 'select', 'currentValue' => current_value, 'options' => options.map(&:to_h) }
  end
end
