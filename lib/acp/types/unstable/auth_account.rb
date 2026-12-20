# frozen_string_literal: true

class ACP::Types::Unstable::AuthAccount
  # @dynamic label
  attr_reader :label #: String

  # @dynamic description
  attr_reader :description #: String?

  # @dynamic active
  attr_reader :active #: bool?

  # @dynamic name
  attr_reader :name #: String?

  # @dynamic email
  attr_reader :email #: String?

  # @dynamic organization
  attr_reader :organization #: String?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs label: String
  # @rbs description: String?
  # @rbs active: bool?
  # @rbs name: String?
  # @rbs email: String?
  # @rbs organization: String?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(label:, description: nil, active: nil, name: nil, email: nil, organization: nil, meta: nil)
    @label = label
    @description = description
    @active = active
    @name = name
    @email = email
    @organization = organization
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::AuthAccount
  def self.from_h(hash)
    new(
      label: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'label'), 'label'),
      description: ACP::Types::Check.string(hash['description'], 'description', allow_nil: true),
      active: ACP::Types::Check.boolean(hash['active'], 'active', allow_nil: true),
      name: ACP::Types::Check.string(hash['name'], 'name', allow_nil: true),
      email: ACP::Types::Check.string(hash['email'], 'email', allow_nil: true),
      organization: ACP::Types::Check.string(hash['organization'], 'organization', allow_nil: true),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    {
      'label' => label,
      'description' => description,
      'active' => active,
      'name' => name,
      'email' => email,
      'organization' => organization,
      '_meta' => meta
    }.compact
  end
end
