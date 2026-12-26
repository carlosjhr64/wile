@wile_score
Feature: Testing wile score task

  Background:
    * Given command "./bin/wile"

  Scenario: score a single file
    * Given option "score lib/wile/usage.rb"
    * When we run command
    * Then exit status is "0"
    * Then stderr is ""
    * Then stdout includes "lib/wile/usage.rb"
    * Then stdout does not include "Total"

  Scenario: score multiple files with context
    * Given option "score lib/wile/run.rb lib/wile/usage.rb --context=5"
    * When we run command
    * Then exit status is "0"
    * Then stderr is ""
    * Then stdout includes "lib/wile/run.rb"
    * Then stdout includes "lib/wile/usage.rb"
    * Then stdout includes "Total"

  Scenario: score lib/wile files against fixture
    * Given option "score $(git ls-files 'lib/wile/*.rb') --context=7"
    * When we run command
    * Then exit status is "0"
    * Then stderr is ""
    * Then stdout is fixture 'score-7.txt'

  Scenario: score with no arguments
    * Given option "score"
    * When we run command
    * Then exit status is "64"
    * Then stderr includes "Takes one or more files"

  Scenario: score with missing file
    * Given option "score no_such_file.rb"
    * When we run command
    * Then exit status is "66"
    * Then stderr includes "Not a file: no_such_file.rb"

  Scenario: score with disallowed option
    * Given option "score lib/wile/usage.rb --force"
    * When we run command
    * Then exit status is "64"
    * Then stderr includes "Takes one or more files"
