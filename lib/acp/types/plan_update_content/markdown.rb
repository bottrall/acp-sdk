# frozen_string_literal: true

class ACP::Types::PlanUpdateContent::Markdown
  # @dynamic plan_id
  attr_reader :plan_id #: String

  # @dynamic content
  attr_reader :content #: String

  # @dynamic path
  attr_reader :path #: String?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs plan_id: String
  # @rbs content: String
  # @rbs path: String?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(plan_id:, content:, path: nil, meta: nil)
    @plan_id = plan_id
    @content = content
    @path = path
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::PlanUpdateContent::Markdown
  def self.from_h(hash)
    new(
      plan_id: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'planId'), 'planId'),
      content: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'content'), 'content'),
      path: ACP::Types::Check.string(hash['path'], 'path', allow_nil: true),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'type' => 'markdown', 'planId' => plan_id, 'content' => content, 'path' => path, '_meta' => meta }.compact
  end
end
