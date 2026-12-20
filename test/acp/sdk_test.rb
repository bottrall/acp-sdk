# frozen_string_literal: true

require 'test_helper'
require 'open3'

describe ACP do
  def run_without_bundler(script)
    load_path = [File.expand_path('../../lib', __dir__), *Gem.loaded_specs.fetch('zeitwerk').full_require_paths]
    includes = load_path.flat_map { |path| ['-I', path] }
    unbundled = { 'RUBYOPT' => nil, 'BUNDLER_SETUP' => nil }
    out, err, status = Open3.capture3(unbundled, RbConfig.ruby, *includes, '-e', "require 'acp/sdk'\n#{script}")

    assert_predicate status, :success?, err
    out
  end

  def eager_load_failure
    run_without_bundler(<<~RUBY)
      begin
        Zeitwerk::Loader.eager_load_all
      rescue NameError => e
        print e.name
      end
    RUBY
  end

  def unstable_autoload_source
    run_without_bundler('print File.basename(ACP::Types.autoload?(:Unstable, false).to_s)')
  end

  it 'defines ACP::VERSION when nothing else has loaded version.rb' do
    assert_equal 'true', run_without_bundler('print ACP.const_defined?(:VERSION, false)')
  end

  it 'keeps sdk.rb out of the eager load' do
    refute_equal 'Sdk', eager_load_failure
  end

  it 'keeps version.rb out of the eager load' do
    refute_equal 'Version', eager_load_failure
  end

  it 'does not map types/unstable.rb to ACP::Types::Unstable' do
    refute_equal 'unstable.rb', unstable_autoload_source
  end

  it 'does not map the types/unstable directory to ACP::Types::Unstable' do
    refute_equal 'unstable', unstable_autoload_source
  end
end
