# frozen_string_literal: true

class ACP::Types::CreateElicitationResponse::Action::Accept
  # @dynamic content
  attr_reader :content #: (Hash[String, String | Integer | Numeric | bool | Array[String]])?

  # @rbs content: (Hash[String, String | Integer | Numeric | bool | Array[String]])?
  # @rbs return: void
  def initialize(content: nil)
    @content = content
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::CreateElicitationResponse::Action::Accept
  def self.from_h(hash)
    content = ACP::Types::Check.hash(hash['content'], 'content', allow_nil: true) do |value, path|
      ACP::Types::Check.one_of(value, path, [String, Integer, Numeric, TrueClass, FalseClass, Array]) do |item, path|
        ACP::Types::Check.string(item, path)
      end
    end
    new(content:)
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'action' => 'accept', 'content' => content }.compact
  end
end
