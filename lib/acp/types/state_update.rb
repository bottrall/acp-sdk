# frozen_string_literal: true

module ACP::Types::StateUpdate
  # @rbs!
  #   type t = ACP::Types::StateUpdate::Running
  #          | ACP::Types::StateUpdate::Idle
  #          | ACP::Types::StateUpdate::RequiresAction
  #          | ACP::Types::StateUpdate::Unknown
  #          | Hash[String, untyped]

  # @rbs hash: Hash[String, untyped]
  # @rbs return: t
  def self.from_h(hash)
    case hash['state']
    when 'running' then ACP::Types::StateUpdate::Running.from_h(hash)
    when 'idle' then ACP::Types::StateUpdate::Idle.from_h(hash)
    when 'requires_action' then ACP::Types::StateUpdate::RequiresAction.from_h(hash)
    when 'unknown' then ACP::Types::StateUpdate::Unknown.from_h(hash)
    else hash
    end
  end
end
