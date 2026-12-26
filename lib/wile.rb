# frozen_string_literal: true

## Standard libraries:
require 'English'
require 'tmpdir'
autoload :Digest,     'digest'
autoload :ERB,        'erb'
autoload :Etc,        'etc'
autoload :FileUtils,  'fileutils'
autoload :Find,       'find'
autoload :JSON,       'json'
autoload :Prism,      'prism'
autoload :RbConfig,   'rbconfig'
autoload :Shellwords, 'shellwords'

## Third-party gems:
autoload :HelpParser, 'help_parser'
require 'colorize'
# wile: require 'tmuxinator'

String.disable_colorization = true unless $stdout.tty? &&
                                          ENV['NO_COLOR'].to_s.empty? &&
                                          ENV['TERM'] != 'dumb'

# The Wile module is the main namespace for the Wile application.
module Wile
  ROOT = File.expand_path('..', __dir__)
  VERSION = '0.11.261226' # Must match .version
  CUSTOM = '.wile'
  autoload_relative :Run,                  'wile/run'
  autoload_relative :Sysexits,             'wile/sysexits'
  autoload_relative :Utilities,            'wile/utilities'
  autoload_relative :UtilitiesRefinements, 'wile/utilities_refinements'
  autoload_relative :WileRefinements,      'wile/wile_refinements'
end
