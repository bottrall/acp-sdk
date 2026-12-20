# frozen_string_literal: true

class ACP::Types::Unstable::CursorAnchor::Compaction
  # @dynamic compaction_id
  attr_reader :compaction_id #: String

  # @dynamic position
  attr_reader :position #: String

  # @dynamic meta
  attr_reader :meta #: Hash[String, untyped]?

  # @rbs compaction_id: String
  # @rbs position: String
  # @rbs meta: Hash[String, untyped]?
  # @rbs return: void
  def initialize(compaction_id:, position:, meta: nil)
    @compaction_id = compaction_id
    @position = position
    @meta = meta
    freeze
  end

  # @rbs hash: Hash[String, untyped]
  # @rbs return: ACP::Types::Unstable::CursorAnchor::Compaction
  def self.from_h(hash)
    new(
      compaction_id: ACP::Types::Check.string(ACP::Types::Check.key(hash, 'compactionId'), 'compactionId'),
      position: ACP::Types::Check.key(hash, 'position'),
      meta: hash['_meta']
    )
  end

  # @rbs return: Hash[String, untyped]
  def to_h
    { 'type' => 'compaction', 'compactionId' => compaction_id, 'position' => position, '_meta' => meta }.compact
  end
end
