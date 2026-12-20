# frozen_string_literal: true

class ACP::Types::Unstable::SessionUpdate::ToolCall
  # @dynamic tool_call_id
  attr_reader :tool_call_id #: String

  # @dynamic title
  attr_reader :title #: String

  # @dynamic name
  attr_reader :name #: String?

  # @dynamic kind
  attr_reader :kind #: String?

  # @dynamic status
  attr_reader :status #: String?

  # @dynamic content
  attr_reader :content #: Array[ACP::Types::ToolCallContent::t]?

  # @dynamic locations
  attr_reader :locations #: Array[ACP::Types::ToolCallLocation]?

  # @dynamic raw_input
  attr_reader :raw_input #: untyped

  # @dynamic raw_output
  attr_reader :raw_output #: untyped

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs tool_call_id: String
  # @rbs title: String
  # @rbs name: String?
  # @rbs kind: String?
  # @rbs status: String?
  # @rbs content: Array[ACP::Types::ToolCallContent::t]?
  # @rbs locations: Array[ACP::Types::ToolCallLocation]?
  # @rbs raw_input: untyped
  # @rbs raw_output: untyped
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(
    tool_call_id:,
    title:,
    name: nil,
    kind: nil,
    status: nil,
    content: nil,
    locations: nil,
    raw_input: nil,
    raw_output: nil,
    meta: nil
  )
    @tool_call_id = tool_call_id
    @title = title
    @name = name
    @kind = kind
    @status = status
    @content = content
    @locations = locations
    @raw_input = raw_input
    @raw_output = raw_output
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::SessionUpdate::ToolCall
  def self.from_h(hash)
    content = ACP::Types::Check.array(hash['content'], 'content', allow_nil: true) do |item, path|
      ACP::Types::Check.object(item, path, ACP::Types::ToolCallContent)
    end
    locations = ACP::Types::Check.array(hash['locations'], 'locations', allow_nil: true) do |item, path|
      ACP::Types::Check.object(item, path, ACP::Types::ToolCallLocation)
    end
    new(
      tool_call_id: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'toolCallId'), 'toolCallId'),
      title: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'title'), 'title'),
      name: ACP::Types::Check.string(hash['name'], 'name', allow_nil: true),
      kind: ACP::Types::Check.enum(
        hash['kind'],
        'kind',
        %w[read edit delete move search execute think fetch switch_mode other],
        allow_nil: true
      ),
      status: ACP::Types::Check.enum(
        hash['status'],
        'status',
        %w[pending in_progress completed failed],
        allow_nil: true
      ),
      content:,
      locations:,
      raw_input: hash['rawInput'],
      raw_output: hash['rawOutput'],
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    {
      'sessionUpdate' => 'tool_call',
      'toolCallId' => tool_call_id,
      'title' => title,
      'name' => name,
      'kind' => kind,
      'status' => status,
      'content' => content&.map(&:to_h),
      'locations' => locations&.map(&:to_h),
      'rawInput' => raw_input,
      'rawOutput' => raw_output,
      '_meta' => meta
    }.compact
  end
end
