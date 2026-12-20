# frozen_string_literal: true

module TypeGenerator::Plan
  extend self

  # @rbs schema: Hash[String, untyped]
  # @rbs unstable_schema: Hash[String, untyped]?
  # @rbs return: Hash[String, String]
  def files(schema, unstable_schema = nil)
    defs = schema.fetch('$defs')
    roots = defs.select { |_, definition| definition.key?('x-method') }.keys
    pass = TypeGenerator::Schema.new(defs)
    generated, = generate(pass, roots)
    stable = generated
             .merge(TypeGenerator::ALIASES.to_h { |name, target| alias_file(pass, name, pass.const(target)) })
             .sort.to_h
    return stable unless unstable_schema

    stable.merge(unstable_files(defs, unstable_schema))
  end

  # Identical defs resolve to the stable classes, so the stable namespace is
  # byte-identical whether or not a caller opts in.
  #
  # @rbs defs: Hash[String, Hash[String, untyped]]
  # @rbs unstable_schema: Hash[String, untyped]
  # @rbs return: Hash[String, String]
  def unstable_files(defs, unstable_schema)
    unstable_defs = unstable_schema.fetch('$defs')
    roots = unstable_defs.select { |_, definition| definition.key?('x-method') }.keys
    schema = TypeGenerator::Schema.new(unstable_defs, twins: twins(defs, unstable_defs))
    generated, aliases = generate(schema, roots)
    generated.merge(opt_in_file(generated.keys, aliases))
  end

  # The unstable schema points the docs links of defs it otherwise leaves alone
  # at the draft docs. Such a def needs a class of its own only when it refers
  # to a twin, whose class the stable one would not hold.
  #
  # @rbs defs: Hash[String, Hash[String, untyped]]
  # @rbs unstable_defs: Hash[String, Hash[String, untyped]]
  # @rbs return: Array[String]
  def twins(defs, unstable_defs)
    differing = unstable_defs.reject { |name, definition| defs[name] == definition }
    changed = differing.reject { |name, definition| defs[name] == stable_docs(definition) }.keys
    with_referrers(differing.except(*changed), changed)
  end

  # @rbs node: untyped
  # @rbs return: untyped
  def stable_docs(node)
    case node
    when Hash then node.transform_values { |value| stable_docs(value) }
    when Array then node.map { |value| stable_docs(value) }
    when String then node.gsub('/protocol/v1/draft/', '/protocol/v1/')
    else node
    end
  end

  # @rbs relinked: Hash[String, Hash[String, untyped]]
  # @rbs twins: Array[String]
  # @rbs return: Array[String]
  def with_referrers(relinked, twins)
    referrers = relinked.select { |_, definition| refs(definition).intersect?(twins) }.keys
    referrers.empty? ? twins : with_referrers(relinked.except(*referrers), twins + referrers)
  end

  # @rbs node: untyped
  # @rbs return: Array[String]
  def refs(node)
    case node
    when Hash
      node.flat_map { |key, value| key == '$ref' ? [TypeGenerator::Naming.ref_name(value)] : refs(value) }
    when Array then node.flat_map { |value| refs(value) }
    else []
    end
  end

  # Aliases are required after the classes they alias: nothing autoloads here,
  # so constant assignment evaluates its target.
  #
  # @rbs paths: Array[String]
  # @rbs aliases: Array[String]
  # @rbs return: Hash[String, String]
  def opt_in_file(paths, aliases)
    classes, alias_files = paths.partition { |path| !aliases.include?(path) }
    requires = [*classes, *alias_files].map { |path| "require_relative '#{path.delete_suffix('.rb')}'" }
    { 'unstable.rb' => <<~RUBY }
      # frozen_string_literal: true

      module ACP::Types::Unstable
      end

      #{requires.join("\n")}
    RUBY
  end

  # A subsumed def gets an alias, not a class: a standalone to_h would drop the
  # discriminator tag the variant stamps. The alias file replaces only the
  # def's own class file, since its nested union modules are still referenced;
  # a def several variant classes subsume has no single alias target, so it
  # gets no file.
  #
  # @rbs schema: TypeGenerator::Schema
  # @rbs roots: Array[String]
  # @rbs return: [Hash[String, String], Array[String]]
  def generate(schema, roots)
    seen = reachable(schema, roots.map { |name| [name, :normal] }, {})
    subsumed = seen.filter_map { |name, status| [name, status.first] if status.is_a?(Array) && status.size == 1 }.to_h
    defs = schema.with_subsumed(subsumed)
    # The alias is declared at the def's own constant and targets its variant,
    # so this pass emits it only when it generates both.
    aliased = subsumed.select { |name, _| schema.generated?(name) && defs.generated?(name) }
    files = seen.flat_map do |name, status|
      if status == :normal then TypeGenerator::Resolve.definition_files(defs, name)
      else
        own = TypeGenerator::Naming.path(schema.const(name))
        kept = TypeGenerator::Resolve.definition_files(defs, name).reject { |path, _| path == own }
        kept.push(alias_file(schema, name, aliased[name])) if aliased[name]
        kept
      end
    end.sort.to_h
    aliases = aliased.map { |name, _| TypeGenerator::Naming.path(schema.const(name)) }.sort
    [files, aliases]
  end

  # @rbs defs: TypeGenerator::Schema
  # @rbs pending: Array[[String, TypeGenerator::Plan::reach]]
  # @rbs seen: Hash[String, TypeGenerator::Plan::reach]
  # @rbs return: Hash[String, TypeGenerator::Plan::reach]
  def reachable(defs, pending, seen)
    first, *rest = pending
    return seen unless first

    name, edge = first
    case (prior = seen.fetch(name, nil))
    when :normal then reachable(defs, rest, seen)
    when Array then reachable(defs, rest, seen.merge(name => edge.is_a?(Array) ? prior | edge : edge))
    else
      # Traversal continues through subsumed defs: their fields inline into the
      # variant classes, so refs inside them still generate classes.
      reachable(defs, rest + edges(defs, name), seen.merge(name => edge))
    end
  end

  # @rbs defs: TypeGenerator::Schema
  # @rbs name: String
  # @rbs return: Array[[String, TypeGenerator::Plan::reach]]
  def edges(defs, name)
    definition = defs.fetch(name)
    normal = plain_refs(definition).map { |ref| [ref, :normal] } #: Array[[String, TypeGenerator::Plan::reach]]
    claimed = subsumed_edges(defs, name).map { |ref, variant| [ref, [variant]] } #: Array[[String, TypeGenerator::Plan::reach]]
    normal + claimed
  end

  # A subsuming option's allOf ref is not a normal edge — the refed def's
  # fields inline into the variant class — but the option's own properties
  # keep theirs.
  #
  # @rbs node: untyped
  # @rbs return: Array[String]
  def plain_refs(node)
    case node
    when Hash
      node = node.except('allOf') if TypeGenerator::Unions.subsumes_ref?(node)
      node.flat_map { |key, value| key == '$ref' ? [TypeGenerator::Naming.ref_name(value)] : plain_refs(value) }
    when Array then node.flat_map { |value| plain_refs(value) }
    else []
    end
  end

  # @rbs defs: TypeGenerator::Schema
  # @rbs name: String
  # @rbs return: Array[[String, String]]
  def subsumed_edges(defs, name)
    union = TypeGenerator::Resolve.union_const(defs, name)
    union ? TypeGenerator::Unions.variant_refs(defs, union, defs.fetch(name)) : []
  end

  # @rbs schema: TypeGenerator::Schema
  # @rbs name: String
  # @rbs target: String
  # @rbs return: TypeGenerator::file
  def alias_file(schema, name, target)
    const = schema.const(name)
    rbs = "# @rbs!\n#   class #{const} = #{target}\n"
    [TypeGenerator::Naming.path(const), "#{TypeGenerator::HEADER}\n#{rbs}\n#{const} = #{target}\n"]
  end
end
