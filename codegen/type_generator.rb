# frozen_string_literal: true

module TypeGenerator
  extend self

  NAMESPACE = 'ACP::Types'
  UNSTABLE_NAMESPACE = "#{NAMESPACE}::Unstable".freeze #: String

  # Hand-authored files living inside the generated tree: every generated
  # from_h raises ParseError and calls Check, but no schema def produces them.
  # The Rakefile neither emits nor deletes them, so regeneration preserves them
  # and types:check's diff still covers the whole tree.
  SUPPORT_FILES = %w[check.rb parse_error.rb].freeze #: Array[String]
  HEADER = "# frozen_string_literal: true\n"
  MAX_LINE_LENGTH = 120

  # schemars flattens these Rust enums into their parent object without naming
  # the field that holds them, so the names follow the Rust SDK's.
  FLATTENED_UNION_ATTRS = {
    'CreateElicitationRequest' => 'mode',
    'CreateElicitationResponse' => 'action',
    'ElicitationFormMode' => 'scope',
    'ElicitationUrlMode' => 'scope',
    'IdleStateUpdate' => 'stop_reason',
    'InitialSessionConfigOption' => 'value',
    'SessionConfigOption' => 'kind',
    'SetSessionConfigOptionRequest' => 'value'
  }.freeze #: Hash[String, String]

  # The schema can't mark where null differs from absent; these fields document "Set to null to clear".
  CLEARABLE = { 'SessionInfoUpdate' => %w[title updatedAt] }.freeze #: Hash[String, Array[String]]

  ALIASES = {
    'SessionListRequest' => 'ListSessionsRequest',
    'SessionListResponse' => 'ListSessionsResponse',
    'SessionLoadRequest' => 'LoadSessionRequest',
    'SessionNewRequest' => 'NewSessionRequest',
    'SessionPromptRequest' => 'PromptRequest'
  }.freeze #: Hash[String, String]

  # Ruby reserved words can't be local variables or plain identifiers in the
  # generated from_h/to_h bodies, so their attrs get a trailing underscore;
  # the JSON key stays as the schema spells it.
  RUBY_KEYWORDS = %w[
    __ENCODING__ __LINE__ __FILE__ BEGIN END alias and begin break case class
    def defined? do else elsif end ensure false for if in module next nil not
    or redo rescue retry return self super then true undef unless until when
    while yield
  ].freeze #: Array[String]

  PRIMITIVES = { 'boolean' => 'bool', 'integer' => 'Integer', 'number' => 'Numeric', 'string' => 'String' }.freeze #: Hash[String, String]

  RUBY_CLASSES = {
    'boolean' => %w[TrueClass FalseClass],
    'integer' => %w[Integer],
    'number' => %w[Numeric],
    'string' => %w[String],
    'array' => %w[Array]
  }.freeze #: Hash[String, Array[String]]

  CHECK = 'ACP::Types::Check'

  # A variant class named after one of these would shadow it in the RBS of its
  # union's namespace, where the generated signatures refer to it unqualified.
  CORE_CLASSES = %w[Array Hash Integer Numeric String].freeze #: Array[String]

  RAW_HASH = 'Hash[String, untyped]'

  TYPELESS_PROPERTY_KEYS = %w[type $ref allOf anyOf].freeze #: Array[String]

  class Type
    # @rbs @nullable: bool

    # @dynamic rbs
    attr_reader :rbs #: String
    # @dynamic from
    attr_reader :from #: TypeGenerator::conversion?
    # @dynamic to
    attr_reader :to #: TypeGenerator::conversion?
    # @dynamic check
    attr_reader :check #: TypeGenerator::check?

    # @rbs rbs: String
    # @rbs from: TypeGenerator::conversion?
    # @rbs to: TypeGenerator::conversion?
    # @rbs nullable: bool
    # @rbs check: TypeGenerator::check?
    # @rbs return: void
    def initialize(rbs:, from: nil, to: nil, nullable: false, check: nil)
      @rbs = rbs
      @from = from
      @to = to
      @nullable = nullable
      @check = check
      freeze
    end

    # @rbs return: bool
    def nullable? = @nullable
  end

  class Field
    # @rbs @required: bool
    # @rbs @nullable: bool
    # @rbs @clearable: bool
    # @rbs @flattened: bool

    # A flattened field has no JSON key: schemars merges its union variant's properties into the parent.
    #
    # @dynamic json
    attr_reader :json #: String?
    # @dynamic attr
    attr_reader :attr #: String
    # @dynamic type
    attr_reader :type #: TypeGenerator::Type
    # @dynamic null_default
    attr_reader :null_default #: String?

    # @rbs attr: String
    # @rbs type: TypeGenerator::Type
    # @rbs required: bool
    # @rbs nullable: bool
    # @rbs json: String?
    # @rbs clearable: bool
    # @rbs flattened: bool
    # @rbs null_default: String?
    # @rbs return: void
    def initialize(attr:, type:, required:, nullable:, json: nil, clearable: false, flattened: false, null_default: nil)
      @json = json
      @attr = attr
      @type = type
      @required = required
      @nullable = nullable
      @clearable = clearable
      @flattened = flattened
      @null_default = null_default
      freeze
    end

    # @rbs return: bool
    def required? = @required

    # @rbs return: bool
    def nullable? = @nullable

    # @rbs return: bool
    def clearable? = @clearable

    # @rbs return: bool
    def flattened? = @flattened

    # @rbs return: bool
    def nilable? = !required? || nullable?
  end

  class Schema
    # @rbs @defs: Hash[String, Hash[String, untyped]]
    # @rbs @twins: Array[String]?
    # @rbs @subsumed: Hash[String, String]?

    # @rbs defs: Hash[String, Hash[String, untyped]]
    # @rbs twins: Array[String]?
    # @rbs subsumed: Hash[String, String]?
    # @rbs return: void
    def initialize(defs, twins: nil, subsumed: nil)
      @defs = defs
      @twins = twins
      @subsumed = subsumed
      freeze
    end

    # @rbs name: String
    # @rbs return: Hash[String, untyped]
    def fetch(name) = @defs.fetch(name)

    # @rbs name: String
    # @rbs return: String
    def const(name) = "#{@twins&.include?(name) ? UNSTABLE_NAMESPACE : NAMESPACE}::#{name}"

    # A subsumed def's files live under its variant, whether or not the def changed.
    #
    # @rbs name: String
    # @rbs return: bool
    def generated?(name) = @twins.nil? || nested_const(name).start_with?("#{UNSTABLE_NAMESPACE}::")

    # A subsumed def's nested declarations live under the variant constant
    # that absorbed it: RBS can't declare a namespace under a class alias.
    #
    # @rbs name: String
    # @rbs return: String
    def nested_const(name) = @subsumed&.fetch(name, nil) || const(name)

    # @rbs subsumed: Hash[String, String]
    # @rbs return: TypeGenerator::Schema
    def with_subsumed(subsumed) = Schema.new(@defs, twins: @twins, subsumed:)
  end

  class Variants
    # @dynamic tag
    attr_reader :tag #: String?
    # @dynamic tagged
    attr_reader :tagged #: Array[[Hash[String, untyped], String]]
    # @dynamic untagged
    attr_reader :untagged #: Array[[Hash[String, untyped], String]]

    # @rbs tag: String?
    # @rbs tagged: Array[[Hash[String, untyped], String]]
    # @rbs untagged: Array[[Hash[String, untyped], String]]
    # @rbs return: void
    def initialize(tag:, tagged:, untagged:)
      @tag = tag
      @tagged = tagged
      @untagged = untagged
      freeze
    end

    # @rbs return: Array[[Hash[String, untyped], String]]
    def all = [*tagged, *untagged]
  end

  Dispatch = Data.define(
    :tag, #: String?
    :tagged, #: Array[[String, String]]
    :untagged #: Array[[String, Array[String]]]
  )

  # @rbs schema: Hash[String, untyped]
  # @rbs unstable_schema: Hash[String, untyped]?
  # @rbs return: Hash[String, String]
  def files(schema, unstable_schema = nil) = Plan.files(schema, unstable_schema)
end

# The stages open `TypeGenerator::Plan`-style namespaces, so the hub module
# above must exist before they load.
require_relative 'type_generator/emit'
require_relative 'type_generator/naming'
require_relative 'type_generator/plan'
require_relative 'type_generator/resolve'
require_relative 'type_generator/unions'
