# frozen_string_literal: true

require 'zeitwerk'
require_relative 'version'

root = __dir__ #: String
required_explicitly = [__FILE__, "#{root}/version.rb", "#{root}/types/unstable.rb", "#{root}/types/unstable"]
loader = Zeitwerk::Loader.new
loader.tag = 'acp-sdk'
loader.push_dir(root, namespace: ACP)
loader.ignore(*required_explicitly)
loader.setup
