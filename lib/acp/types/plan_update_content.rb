# frozen_string_literal: true

module ACP::Types::PlanUpdateContent
  # @rbs!
  #   type t = ACP::Types::PlanUpdateContent::Items
  #          | ACP::Types::PlanUpdateContent::Markdown
  #          | Hash[String, untyped]

  # @rbs hash: Hash[String, untyped]
  # @rbs return: t
  def self.from_h(hash)
    case hash['type']
    when 'items' then ACP::Types::PlanUpdateContent::Items.from_h(hash)
    when 'markdown' then ACP::Types::PlanUpdateContent::Markdown.from_h(hash)
    else hash
    end
  end
end
