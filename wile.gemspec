Gem::Specification.new do |s|
  ## INFO ##
  s.name     = 'wile'
  s.version  = '0.9.261215'
  s.homepage = 'https://github.com/carlosjhr64/wile'
  s.author   = 'CarlosJHR64'
  s.email    = 'carlosjhr64@gmail.com'
  s.date     = '2026-12-15'
  s.licenses = ['MIT']
  ## DESCRIPTION ##
  s.summary  = <<~SUMMARY
    `Wile` is a prescriptive task dispatcher for Ruby gem projects,
    built around a living project template.
  SUMMARY
  s.description = <<~DESCRIPTION
    `Wile` is a prescriptive task dispatcher for Ruby gem projects,
    built around a living project template.

    It scaffolds new projects from the template, keeps existing ones
    aligned with it, and automates the rest of the workflow -- gemspec
    upkeep, testing, and release. There is no configuration file: your
    clone is the configuration, to take as-is or edit and install
    locally.
  DESCRIPTION
  ## FILES ##
  s.require_paths = ['lib']
  s.files = %w[
    .version
    CREDITS.md
    README.md
    bin/wile
    cache/.bin/pane
    cache/.bin/panes
    cache/.config.fish
    cache/.dictionary
    cache/.gemignore
    cache/.gitignore
    cache/.greeting.erb
    cache/.irbrc
    cache/.lexicon
    cache/.prompt.erb
    cache/.reek-strict.yml
    cache/.reek.yml
    cache/.rubocop-strict.yml
    cache/.rubocop.yml
    cache/.ruby-version-floor
    cache/.ruby-version.erb
    cache/.solargraph.yml
    cache/.title.erb
    cache/.version
    cache/.wile/example.rb
    cache/.wileignore
    cache/CREDITS.md
    cache/Gemfile
    cache/Gemfile.lock
    cache/History.txt
    cache/README.md.erb
    cache/TODO.md
    cache/bin/project.erb
    cache/cucumber.yml
    cache/examples/README.md
    cache/features/help.feature.erb
    cache/features/step_definitions/command_steps.rb
    cache/features/support/env.rb
    cache/features/version.feature.erb
    cache/git/hooks/pre-commit
    cache/lib/project.rb.erb
    cache/man/project.md.erb
    cache/pkg/README.md
    cache/test/cons.gz
    cache/test/tc_comments
    cache/test/tc_cucumber_slow
    cache/test/tc_dependency_scrapes
    cache/test/tc_dictionary
    cache/test/tc_encoding
    cache/test/tc_lexicon
    cache/test/tc_lib_tests
    cache/test/tc_lints
    cache/test/tc_readme_rocket_check
    cache/test/tc_reek
    cache/test/tc_rubocop
    cache/test/tc_ruby_syntax
    cache/test/tc_tags
    cache/test/tc_tasks_test
    cache/test/tc_version
    cache/test/tc_weird_filenames
    cache/test/test_helper.rb
    cache/tmp/README.md
    data/command_version.tsv
    dependencies.txt
    lib/wile.rb
    lib/wile/autoloads/cache.rb
    lib/wile/autoloads/code_content.rb
    lib/wile/autoloads/code_data.rb
    lib/wile/autoloads/code_data_function.rb
    lib/wile/autoloads/code_data_valuation.rb
    lib/wile/autoloads/code_stats.rb
    lib/wile/autoloads/command_version.rb
    lib/wile/autoloads/content.rb
    lib/wile/autoloads/dependencies.rb
    lib/wile/autoloads/gem_utils.rb
    lib/wile/autoloads/gemspec.rb
    lib/wile/autoloads/git.rb
    lib/wile/autoloads/info.rb
    lib/wile/autoloads/manpage.rb
    lib/wile/autoloads/methods.rb
    lib/wile/autoloads/nvim_files.rb
    lib/wile/autoloads/options_dictionary.rb
    lib/wile/autoloads/order_optimizer.rb
    lib/wile/autoloads/project.rb
    lib/wile/autoloads/readme.rb
    lib/wile/autoloads/receivers.rb
    lib/wile/autoloads/responds.rb
    lib/wile/autoloads/test.rb
    lib/wile/autoloads/thread_pool.rb
    lib/wile/help.rb
    lib/wile/requires.rb
    lib/wile/run.rb
    lib/wile/sysexits.rb
    lib/wile/tasks.rb
    lib/wile/tasks/build.rb
    lib/wile/tasks/bump.rb
    lib/wile/tasks/compare.rb
    lib/wile/tasks/content.rb
    lib/wile/tasks/cp.rb
    lib/wile/tasks/dependencies.rb
    lib/wile/tasks/dictionary.rb
    lib/wile/tasks/gemcheck.rb
    lib/wile/tasks/gemfile.rb
    lib/wile/tasks/help.rb
    lib/wile/tasks/info.rb
    lib/wile/tasks/install.rb
    lib/wile/tasks/lexicon.rb
    lib/wile/tasks/list.rb
    lib/wile/tasks/methods.rb
    lib/wile/tasks/mkdir.rb
    lib/wile/tasks/note.rb
    lib/wile/tasks/nvim.rb
    lib/wile/tasks/order.rb
    lib/wile/tasks/oscheck.rb
    lib/wile/tasks/publish.rb
    lib/wile/tasks/receivers.rb
    lib/wile/tasks/review.rb
    lib/wile/tasks/ruby.rb
    lib/wile/tasks/tc.rb
    lib/wile/tasks/test.rb
    lib/wile/tasks/todo.rb
    lib/wile/tasks/update.rb
    lib/wile/usage.rb
    lib/wile/usage_error.rb
    lib/wile/utilities.rb
    lib/wile/utilities_refinements.rb
    lib/wile/wile_refinements.rb
    man/wile.1
    man/wile.md
    pkg/README.md
  ]
  s.executables << 'wile'
  ## REQUIREMENTS ##
  s.add_runtime_dependency 'colora', '~> 2.0', '>= 2.0.261215'
  s.add_runtime_dependency 'colorize', '~> 1.1', '>= 1.1.0'
  s.add_runtime_dependency 'cucumber', '~> 12.0', '>= 12.0.1'
  s.add_runtime_dependency 'etc', '~> 1.5', '>= 1.5.1'
  s.add_runtime_dependency 'fileutils', '~> 1.8', '>= 1.8.1'
  s.add_runtime_dependency 'help_parser', '~> 10.0', '>= 10.0.261206'
  s.add_runtime_dependency 'parser', '~> 3.3', '>= 3.3.14'
  s.add_runtime_dependency 'reek', '~> 6.6', '>= 6.6.0'
  s.add_runtime_dependency 'ripper-tags', '~> 1.0', '>= 1.0.2'
  s.add_runtime_dependency 'rubocop', '~> 1.93', '>= 1.93.0'
  s.add_runtime_dependency 'test-unit', '~> 3.8', '>= 3.8.0'
  s.add_runtime_dependency 'tmuxinator', '~> 3.4', '>= 3.4.3'
  s.requirements << 'agy: 1.5'
  s.requirements << 'apt-get: 2.6'
  s.requirements << 'clear: 6.4'
  s.requirements << 'diff: 3.8'
  s.requirements << 'dpkg-query: 1.21'
  s.requirements << 'fish: 4.9'
  s.requirements << 'gem: 4.0'
  s.requirements << 'git: 2.39'
  s.requirements << 'man: 2.11'
  s.requirements << 'md5sum: 9.1'
  s.requirements << 'ncal: 2019'
  s.requirements << 'pandoc: 2.17'
  s.requirements << 'rbenv: 1.3'
  s.required_ruby_version = '~> 4.0', '>= 4.0.0'
  s.requirements << 'ruby-parse: 3.3'
  s.requirements << 'sudo: 1.9'
  s.requirements << 'tmux: 3.3'
  s.requirements << 'tput: 6.4'
  s.requirements << 'uname: 9.1'
end
