# frozen_string_literal: true

# wile: os `git`

# Load required libraries and stuff
require 'open3'
require 'pty'
require 'io/console'
require 'colorize'
require 'json'
require 'digest'
require 'fileutils'

# Read all available output from a PTY master until EOF or Linux EIO.
def read_pty(io)
  buf = +''
  loop { buf << io.readpartial(4096) }
rescue EOFError, Errno::EIO
  buf
end

# Collect stdout/stderr from PTY masters and wait for pid.
def collect_pty(pid, out_r, err_r)
  err = Thread.new { read_pty(err_r) }
  [read_pty(out_r), err.value, Process.wait2(pid).last]
end

# Spawn cmd with stdout and stderr PTYs and return [stdout, stderr, status].
def spawn_with_pty(cmd, out_r, out_w)
  PTY.open do |err_r, err_w|
    pid = Process.spawn(cmd, out: out_w, err: err_w.tap(&:raw!))
    [out_w, err_w].each(&:close)
    collect_pty(pid, out_r, err_r)
  end
end

# Run cmd with stdout and stderr attached to PTYs so tty? is true on both.
def capture3_tty(cmd)
  PTY.open { |out_r, out_w| spawn_with_pty(cmd, out_r, out_w.tap(&:raw!)) }
end

# Assert that output matches string wrapped in the given ANSI color code.
def assert_colored(actual, color, string)
  code = String.color_codes.fetch(color.to_sym)
  pat = /\A\e\[(?:0;)?#{code}(?:;49)?m#{Regexp.escape(string)}\e\[0m\z/
  return if pat.match?(actual)

  raise "Expected #{color} #{string.inspect}. Got #{actual.inspect}"
end

# Ensure lib is on RUBYLIB even when running under rbenv shims
paths = ENV['RUBYLIB'].to_s.split(':')
ENV['RUBYLIB'] = (['lib'] + paths).reject(&:empty?).uniq.join(':')

Before('@local') do
  skip_this_scenario unless `git config user.name`.strip == 'CarlosJHR64'
end
