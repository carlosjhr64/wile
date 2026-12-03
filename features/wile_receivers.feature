@wile_receivers
Feature: Testing wile receivers task

  Background:
    * Given command "./bin/wile"

  Scenario: receivers
    * Given option "receivers"
    * When we run command
    * Then exit status is "0"
    * Then stderr is ""
    * Then stdout includes "## Array ##"
    * Then stdout includes "## Hash ##"
    * Then stdout includes "## Integer ##"
    * Then stdout includes "## Set ##"
    * Then stdout includes "## String ##"
    * Then stdout includes "## Time ##"
    * Then stdout includes "RECEIVERS_USAGE"

  Scenario: receivers with unexpected argument
    * Given option "receivers extra"
    * When we run command
    * Then exit status is "64"
    * Then stderr includes "Takes no arguments."

  Scenario: receivers with disallowed option
    * Given option "receivers --force"
    * When we run command
    * Then exit status is "64"
    * Then stderr includes "Takes no arguments."
