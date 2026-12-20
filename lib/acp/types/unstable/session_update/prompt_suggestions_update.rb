# frozen_string_literal: true

class ACP::Types::Unstable::SessionUpdate::PromptSuggestionsUpdate
  # @dynamic suggestions
  attr_reader :suggestions #: Array[ACP::Types::Unstable::PromptSuggestion]

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs suggestions: Array[ACP::Types::Unstable::PromptSuggestion]
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(suggestions:, meta: nil)
    @suggestions = suggestions
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::SessionUpdate::PromptSuggestionsUpdate
  def self.from_h(hash)
    suggestions = ACP::Types::Check.array(ACP::Types::Check.key(hash, 'suggestions'), 'suggestions') do |item, path|
      ACP::Types::Check.object(item, path, ACP::Types::Unstable::PromptSuggestion)
    end
    new(suggestions:, meta: hash['_meta'])
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    {
      'sessionUpdate' => 'prompt_suggestions_update',
      'suggestions' => suggestions.map(&:to_h),
      '_meta' => meta
    }.compact
  end
end
