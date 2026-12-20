# frozen_string_literal: true

class ACP::Types::Unstable::SessionConfigOption
  # @dynamic id
  attr_reader :id #: String

  # @dynamic name
  attr_reader :name #: String

  # @dynamic description
  attr_reader :description #: String?

  # @dynamic category
  attr_reader :category #: String?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @dynamic kind
  attr_reader :kind #: ACP::Types::Unstable::SessionConfigOption::Kind::t

  # @rbs id: String
  # @rbs name: String
  # @rbs description: String?
  # @rbs category: String?
  # @rbs meta: Hash[String, untyped]?
  # @rbs kind: ACP::Types::Unstable::SessionConfigOption::Kind::t
  # @rbs return: void
  def initialize(id:, name:, kind:, description: nil, category: nil, meta: nil)
    @id = id
    @name = name
    @description = description
    @category = category
    @meta = meta
    @kind = kind
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::SessionConfigOption
  def self.from_h(hash)
    new(
      id: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'id'), 'id'),
      name: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'name'), 'name'),
      description: ACP::Types::Check.string(hash['description'], 'description', allow_nil: true),
      category: hash['category'],
      meta: hash['_meta'],
      kind: ACP::Types::Unstable::SessionConfigOption::Kind.from_h(hash)
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    {
      'id' => id,
      'name' => name,
      'description' => description,
      'category' => category,
      '_meta' => meta
    }.compact.merge(kind.to_h)
  end
end
