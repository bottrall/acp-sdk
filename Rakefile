# frozen_string_literal: true

require 'fileutils'
require 'json'
require 'rake/testtask'
require 'rbconfig'
require 'rubocop/rake_task'
require 'tmpdir'
require_relative 'codegen/schema_diff'
require_relative 'codegen/type_generator'

GEMSPEC = 'acp-sdk.gemspec'
CODEGEN_SIGNATURES = %r{\Asig/[^/]+/codegen/}

requested_tests = ENV.delete('TEST')&.split(',')
whole_suite = requested_tests.nil? && !ENV.key?('TESTOPTS')

Rake::TestTask.new(:test) do |t|
  t.libs << 'test' << 'lib'
  t.test_files = FileList[*(requested_tests || 'test/**/*_test.rb')]
  t.ruby_opts << '-rsupport/coverage' if whole_suite
  t.warning = false
end

RuboCop::RakeTask.new(:lint) do |t|
  t.options = ['--ignore-parent-exclusion', *ENV.fetch('RUBOCOP_OPTS', '').split]
end

def write_types(dir)
  schemas = [JSON.parse(File.read('schema/schema.json')), JSON.parse(File.read('schema/schema.unstable.json'))]
  TypeGenerator.files(*schemas).each do |path, source|
    target = File.join(dir, path)
    mkdir_p File.dirname(target), verbose: false
    File.write(target, source)
  end
end

def write_signatures(output)
  FileUtils.rm_rf(output)
  FileUtils.mkdir_p(output)
  sh 'rbs-inline', '--opt-out', "--output=#{output}", 'lib', 'codegen', verbose: false
end

desc 'Generate lib/acp/types from the vendored schemas, then sig/generated from the inline annotations'
task generate: %w[generate:types generate:rbs]

namespace :generate do
  desc 'Generate lib/acp/types from schema/schema.json and schema/schema.unstable.json'
  task :types do
    stale = Dir.children('lib/acp/types') - TypeGenerator::HAND_WRITTEN_FILES
    stale.each { |entry| rm_rf File.join('lib/acp/types', entry), verbose: false }
    write_types('lib/acp/types')
  end

  desc 'Generate RBS signatures from inline annotations'
  task :rbs do
    write_signatures('sig/generated')
  end

  desc 'Watch lib/ and codegen/ for changes and regenerate RBS files'
  task :watch do
    require 'guard'
    require 'guard/commander'

    Guard.start(no_interactions: true)
  end
end

def read_optional(path, missing)
  File.exist?(path) ? File.read(path) : missing
end

def schema_edition(dir, suffix)
  SchemaDiff::Edition.new(
    schema: JSON.parse(File.read(File.join(dir, "schema#{suffix}.json"))),
    meta: JSON.parse(read_optional(File.join(dir, "meta#{suffix}.json"), '{}'))
  )
end

def schema_release(dir)
  SchemaDiff::Release.new(
    version: read_optional(File.join(dir, 'VERSION'), 'unknown').strip,
    stable: schema_edition(dir, ''),
    unstable: schema_edition(dir, '.unstable')
  )
end

namespace :schema do
  desc 'Print, as Markdown, what changed from the schema directory BEFORE to the one AFTER'
  task :diff do
    puts SchemaDiff.markdown(schema_release(ENV.fetch('BEFORE')), schema_release(ENV.fetch('AFTER')))
  end
end

namespace :types do
  desc 'Fail if lib/acp/types is out of date with the vendored schemas'
  task :check do
    Dir.mktmpdir('types-check') do |dir|
      write_types(dir)
      TypeGenerator::HAND_WRITTEN_FILES.each { |f| FileUtils.cp("lib/acp/types/#{f}", dir) }
      sh "diff -ru lib/acp/types #{dir}" do |ok, _|
        abort 'lib/acp/types is out of date; run bin/generate and commit the result' unless ok
      end
    end
  end
end

def signature_files(pattern)
  Dir[pattern].to_h { |path| [path, File.read(path)] }
end

namespace :rbs do
  desc 'Fail if rbs_collection.lock.yaml is out of date with rbs_collection.yaml or Gemfile.lock'
  task :collection_check do
    before = File.read('rbs_collection.lock.yaml')
    sh 'rbs collection update', verbose: false
    after = File.read('rbs_collection.lock.yaml')
    if before != after
      File.write('rbs_collection.lock.yaml', before)
      abort 'rbs_collection.lock.yaml is out of date; run `rbs collection update` and commit the result'
    end
  end

  desc 'Fail if sig/generated is out of date with lib/ or codegen/'
  task :check do
    FileUtils.mkdir_p(%w[tmp sig/generated])
    Dir.mktmpdir('rbs-check', 'tmp') do |dir|
      write_signatures(dir)
      sh 'diff', '-ru', 'sig/generated', dir do |ok, _|
        abort 'sig/generated is out of date; run bin/generate and commit the result' unless ok
      end
    end
  end

  desc 'Fail if a sig/manual file has no lib or codegen counterpart (file or Zeitwerk namespace dir)'
  task :lint_manual do
    stale = Dir['sig/manual/**/*.rbs'].reject do |file|
      source = file.delete_prefix('sig/manual/').sub(/\.rbs\z/, '.rb')
      source_path = source.start_with?('codegen/') ? source : "lib/#{source}"
      File.exist?(source_path) || Dir.exist?(source_path.delete_suffix('.rb'))
    end
    abort "sig/manual files without a lib or codegen counterpart: #{stale.join(', ')}" unless stale.empty?
  end

  desc 'Fail if a class sig/ declares `< Data` is declared again anywhere in sig/'
  task :lint_data do
    require_relative 'rakelib/sig_check'

    offences = SigCheck.reopened_data_classes(signature_files('sig/**/*.rbs'))
    abort offences.join("\n") unless offences.empty?
  end

  desc 'Fail if sig/generated has a parameter `untyped` although its # @rbs tag gives it a type'
  task :lint_tags do
    require_relative 'rakelib/sig_check'

    offences = SigCheck.untyped_tagged_parameters(signature_files('sig/generated/**/*.rbs'))
    abort offences.join("\n") unless offences.empty?
  end

  desc 'Fail if a signature the gem ships names a type that only sig/_private declares'
  task :validate_shipped do
    require 'steep'
    require_relative 'rakelib/sig_check'

    steepfile = Pathname('Steepfile').expand_path
    project = Steep::Project.new(steepfile_path: steepfile)
    Steep::Project::DSL.parse(project, steepfile.read, filename: steepfile.to_s)
    errors = SigCheck.shipped_errors(project.targets.fetch(0).new_env_loader, %w[sig/generated sig/manual])
    next if errors.empty?

    abort [
      *errors,
      'A project that installs the gem loads sig/generated and sig/manual, not sig/_private: declare the type ' \
      'in sig/manual, as an interface of the methods used, an empty module when a signature extends or ' \
      'includes it, or an empty class when one inherits from it'
    ].join("\n")
  end
end

namespace :steep do
  desc 'Type-check with Steep'
  task :check do
    sh "steep check --no-daemon #{ENV.fetch('STEEP_OPTS', '')}".strip
  end
end

desc 'Check generated types and RBS signatures are current, lint the signatures, then type-check'
task typecheck: %w[
  types:check rbs:check rbs:collection_check rbs:lint_manual rbs:lint_data rbs:lint_tags rbs:validate_shipped
  steep:check
]

desc 'Install the RBS collection'
task :setup do
  sh 'rbs collection install'
end

desc 'Build the gem into pkg/, then install it into an empty GEM_HOME and check it loads'
task :build do
  spec = Gem::Specification.load(GEMSPEC)
  shippable = Dir['lib/**/*.rb', 'sig/**/*.rbs'].grep_v(CODEGEN_SIGNATURES)
  missing = shippable - spec.files
  abort "#{GEMSPEC} leaves out #{missing.join(', ')}" unless missing.empty?

  gem_file = File.join('pkg', spec.file_name)
  FileUtils.mkdir_p(%w[pkg tmp])
  sh 'gem', 'build', GEMSPEC, '--output', gem_file

  Dir.mktmpdir('install', 'tmp') do |dir|
    gem_home = File.expand_path(dir)
    env = { 'GEM_HOME' => gem_home, 'GEM_PATH' => [gem_home, *Gem.path].join(File::PATH_SEPARATOR) }
    check = <<~RUBY
      require 'acp/sdk'
      spec = Gem.loaded_specs.fetch('acp-sdk')
      abort "loaded \#{spec.full_gem_path}, not the built gem" unless spec.full_gem_path.start_with?(ENV['GEM_HOME'])
      Zeitwerk::Loader.eager_load_all
      require 'acp/types/unstable'
      puts "loaded acp-sdk \#{ACP::VERSION} from the built gem"
    RUBY
    Bundler.with_unbundled_env do
      sh env, 'gem', 'install', '--local', '--no-document', gem_file
      sh env, RbConfig.ruby, '-e', check, verbose: false
    end
  end
end
