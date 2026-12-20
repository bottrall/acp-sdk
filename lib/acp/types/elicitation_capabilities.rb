# frozen_string_literal: true

class ACP::Types::ElicitationCapabilities
  # @dynamic form
  attr_reader :form #: ACP::Types::ElicitationFormCapabilities?

  # @dynamic url
  attr_reader :url #: ACP::Types::ElicitationUrlCapabilities?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs form: ACP::Types::ElicitationFormCapabilities?
  # @rbs url: ACP::Types::ElicitationUrlCapabilities?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(form: nil, url: nil, meta: nil)
    @form = form
    @url = url
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::ElicitationCapabilities
  def self.from_h(hash)
    new(
      form: ACP::Types::Check.object(hash['form'], 'form', ACP::Types::ElicitationFormCapabilities, allow_nil: true),
      url: ACP::Types::Check.object(hash['url'], 'url', ACP::Types::ElicitationUrlCapabilities, allow_nil: true),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'form' => form&.to_h, 'url' => url&.to_h, '_meta' => meta }.compact
  end
end
