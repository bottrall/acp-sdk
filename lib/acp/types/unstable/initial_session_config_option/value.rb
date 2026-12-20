# frozen_string_literal: true

module ACP::Types::Unstable::InitialSessionConfigOption::Value
  # @rbs!
  #   type t = ACP::Types::Unstable::InitialSessionConfigOption::Value::Boolean
  #          | ACP::Types::Unstable::InitialSessionConfigOption::Value::ValueId
  #          | Hash[String, untyped]

  # @rbs hash: Hash[String, untyped]
  # @rbs return: t
  def self.from_h(hash)
    case hash['type']
    when 'boolean' then ACP::Types::Unstable::InitialSessionConfigOption::Value::Boolean.from_h(hash)
    when nil then ACP::Types::Unstable::InitialSessionConfigOption::Value::ValueId.from_h(hash)
    else hash
    end
  end
end
