# frozen_string_literal: true

class ACP::Types::Unstable::ClientSessionCapabilities
  # @dynamic compaction
  attr_reader :compaction #: Hash[String, untyped]?

  # @dynamic config_options
  attr_reader :config_options #: ACP::Types::SessionConfigOptionsCapabilities?

  # @dynamic notices
  attr_reader :notices #: Hash[String, untyped]?

  # @dynamic prompt_suggestions
  attr_reader :prompt_suggestions #: ACP::Types::Unstable::PromptSuggestionsCapabilities?

  # @dynamic cursors
  attr_reader :cursors #: Hash[String, untyped]?

  # @dynamic token_usage
  attr_reader :token_usage #: Hash[String, untyped]?

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs compaction: Hash[String, untyped]?
  # @rbs config_options: ACP::Types::SessionConfigOptionsCapabilities?
  # @rbs notices: Hash[String, untyped]?
  # @rbs prompt_suggestions: ACP::Types::Unstable::PromptSuggestionsCapabilities?
  # @rbs cursors: Hash[String, untyped]?
  # @rbs token_usage: Hash[String, untyped]?
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(
    compaction: nil,
    config_options: nil,
    notices: nil,
    prompt_suggestions: nil,
    cursors: nil,
    token_usage: nil,
    meta: nil
  )
    @compaction = compaction
    @config_options = config_options
    @notices = notices
    @prompt_suggestions = prompt_suggestions
    @cursors = cursors
    @token_usage = token_usage
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::ClientSessionCapabilities
  def self.from_h(hash)
    new(
      compaction: hash['compaction'],
      config_options: ACP::Types::Check.object(
        hash['configOptions'],
        'configOptions',
        ACP::Types::SessionConfigOptionsCapabilities,
        allow_nil: true
      ),
      notices: hash['notices'],
      prompt_suggestions: ACP::Types::Check.object(
        hash['promptSuggestions'],
        'promptSuggestions',
        ACP::Types::Unstable::PromptSuggestionsCapabilities,
        allow_nil: true
      ),
      cursors: hash['cursors'],
      token_usage: hash['tokenUsage'],
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    {
      'compaction' => compaction,
      'configOptions' => config_options&.to_h,
      'notices' => notices,
      'promptSuggestions' => prompt_suggestions&.to_h,
      'cursors' => cursors,
      'tokenUsage' => token_usage,
      '_meta' => meta
    }.compact
  end
end
