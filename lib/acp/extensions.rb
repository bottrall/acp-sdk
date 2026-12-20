# frozen_string_literal: true

module ACP::Extensions
  extend self

  # @rbs name: String
  # @rbs return: void
  def validate_name(name)
    return if name.start_with?('_')

    raise ArgumentError, "extension method names must start with '_' (got #{name.inspect})"
  end

  # @rbs names: Array[String]
  # @rbs return: void
  def validate_names(names)
    names.each { |name| validate_name(name) }
  end
end
