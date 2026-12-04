# frozen_string_literal: true

# wile: os `git`

# Load required libraries and stuff
require 'open3'
require 'pty'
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

# Spawn cmd with stderr attached to a PTY and return [stdout, stderr, status].
def spawn_with_pty(cmd, out_r, out_w)
  PTY.open do |err_r, err_w|
    pid = Process.spawn(cmd, out: out_w, err: err_w)
    [out_w, err_w].each(&:close)
    [out_r.read, read_pty(err_r), Process.wait2(pid).last]
  end
end

# Run cmd with stderr attached to a PTY so $stderr.tty? is true.
def capture3_tty(cmd)
  IO.pipe { |out_r, out_w| spawn_with_pty(cmd, out_r, out_w) }
end

# Ensure lib is on RUBYLIB even when running under rbenv shims
paths = ENV['RUBYLIB'].to_s.split(':')
ENV['RUBYLIB'] = (['lib'] + paths).reject(&:empty?).uniq.join(':')

Before('@local') do
  skip_this_scenario unless `git config user.name`.strip == 'CarlosJHR64'
end
