# frozen_string_literal: true
require 'bundler/setup'
require 'bundler/gem_tasks'

require 'bump/tasks'
# move CHANGELOG.md "Unreleased" entries under the new version heading on bump
Bump.changelog = true

task default: ["spec", "rubocop"]

require "rspec/core/rake_task"
RSpec::Core::RakeTask.new(:spec)

desc "Run rubocop"
task :rubocop do
  sh "rubocop --parallel"
end

begin
  require "duel/rake_task"
  Duel::RakeTask.new
rescue LoadError
  # Duel requires Ruby 3.3 or later
end
