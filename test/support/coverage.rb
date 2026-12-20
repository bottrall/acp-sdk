# frozen_string_literal: true

require 'bundler/setup'
require 'simplecov'

SimpleCov.start do
  enable_coverage :branch
  cover 'lib/**/*.rb'
  types_codegen_tests_pin = %r{\Alib/acp/types/(?!check\.rb\z|parse_error\.rb\z)}
  skip types_codegen_tests_pin
  minimum_coverage branch: 100
end
