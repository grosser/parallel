# frozen_string_literal: true

# Duel's configuration: https://github.com/sferik/duel-ruby/blob/main/docs/configuration.md
#
# Duel follows conventions, so set only what differs: benchmarks are in
# duel/**/*_duel.rb, each version's lib/ is first on the load path, a
# change is compared when it touches lib/ or ext/ (or the benchmarks, or
# this file), and releases are tagged v*.
Duel.configure do |c|
  # The library each version's workers require (from the gemspec, unless
  # this says otherwise).
  # c.library = "parallel"

  # The CPU time of the worker processes that Parallel forked, once it
  # has waited for them: the other end of the pipes, which the benchmark
  # thread's and the process's CPU time leave out.
  c.metric("worker_cpu" => { kind: :timed, unit: "ns", floor: 300_000 }) do
    times = Process.times
    ((times.cutime + times.cstime) * 1_000_000_000).round
  end

  # When the workflow comments on a pull request with the report: :always,
  # :results (passed or failed), :changes (failed, couldn't compare, or
  # faster), :failures (failed, or couldn't compare), :improvements
  # (faster), or :never.
  # c.comment = :failures

  # Which runs a regression fails: :every_run, or :pull_requests, for a
  # project where people push to master directly (on GitHub Actions, another
  # run warns and passes, and a pushed commit gets the comment instead, from
  # a workflow job that runs where this is set: see docs/ci.md).
  # c.fail_on = :every_run

  # A label that accepts a regression in a pull request, for a change
  # that's slower on purpose (nil for none).
  # c.accept_label = "duel: accept"

  # What the workflow compares a push with: :before (the commit before it),
  # or :last_passed (the last commit Duel passed, which a branch,
  # duel/passed/master, marks), so small slowdowns add up until they fail.
  # (A workflow job moves the branch where this is set: see docs/ci.md.)
  # c.push_base = :before
end
