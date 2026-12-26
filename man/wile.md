# wile

## NAME

wile -- prescriptive task dispatcher for Ruby gem projects

## SYNOPSIS

`wile [<task>] [<args>...] [:<options>...]`

`wile <options>...`

## DESCRIPTION

**Wile** is a prescriptive task dispatcher for Ruby gem projects,
built around a living project template.

It scaffolds new projects from the template, keeps existing ones
aligned with it, and automates workflow steps -- gemspec upkeep,
testing, and release.

## GET STARTED

- `wile`: Display manual page.
- `wile <options>...`: Query options dictionary for flag details.
- `wile list`: List all available tasks.
- `wile help [<task>]`: Show help for task(s).
- `wile test [<file> [<method>]]`: Run project test suites.

## GLOBAL OPTIONS

- `-h`, `--help`: Show help summary.
- `-v`, `--version`: Show version number.
- `-a`, `--all`: Apply to all targets.
- `--batch`: Run in non-interactive batch mode.
- `-c`, `--check`: Run in check-only mode.
- `--context=INTEGER`: Number of lines of context to display.
- `-d`, `--dump`: Dump internal structure or data.
- `-f`, `--force`: Force execution without safety checks.
- `--format=WORD`: Output format.
- `-l`, `--list`: List items.
- `--name=WORD`: Filter or match by name.
- `--only=CSV`: Select only specified items.
- `-q`, `--quiet`: Suppress non-essential output.
- `-r`, `--raw`: Raw / unformatted output.
- `-s`, `--strict`: Enable strict mode.
- `-t`, `--trace`: Trace execution.
- `-y`, `--yes`: Answer yes to all prompts.

## TASKS

Run `wile list` to list all tasks, or `wile help <task>` for details.

- **build**: Build gem package (see **BUILD**).
- **bump**: Bump project version number (see **BUMP**).
- **compare**: Compare project files with template (see **COMPARE**).
- **content**: Inspect ruby file structure and methods (see **CONTENT**).
- **cp**: Copy template files into project (see **CP**).
- **dependencies**: List ruby and system dependencies (see **DEPENDENCIES**).
- **dictionary**: Manage spelling dictionary (see **DICTIONARY**).
- **gemcheck**: Check for missing gems across rbenv Rubies (see **GEMCHECK**).
- **gemfile**: Generate Gemfile from dependencies (see **GEMFILE**).
- **help**: Show detailed help for tasks (see **HELP**).
- **info**: Display project metadata and configuration (see **INFO**).
- **install**: Build and install gem locally (see **INSTALL**).
- **lexicon**: View and update vocabulary whitelist (see **LEXICON**).
- **list**: List all tasks or filter by pattern (see **LIST**).
- **methods**: Classify methods in your code (see **METHODS**).
- **mkdir**: Create project directory from template (see **MKDIR**).
- **note**: Scrape ruby files for NOTE comments (see **NOTE**).
- **nvim**: Open project files in Neovim (see **NVIM**).
- **order**: Suggest method ordering in ruby files (see **ORDER**).
- **oscheck**: Verify system commands and versions (see **OSCHECK**).
- **publish**: Publish new version to RubyGems (see **PUBLISH**).
- **receivers**: List variable and constant receiver types (see **RECEIVERS**).
- **review**: Interactively review project files (see **REVIEW**).
- **ruby**: List all ruby files in project or git (see **RUBY**).
- **score**: Score ruby files by code-word chunks (see **SCORE**).
- **tc**: List custom unit tests (see **TC**).
- **test**: Run test suites (see **TESTING**).
- **todo**: Display TODO.md or scrape files for TODO comments (see **TODO**).
- **update**: Update project files (see **UPDATE**).

## BUILD

Wile builds the gem package from the project gemspec into the working
directory (`<project>-<version>.gem`):

    $ wile build                    # Build gem package
    $ wile build --force            # Build package even if checks fail

Pre-build checks:

Before building, Wile verifies that:

- Git working directory is clean (`git status` shows no uncommitted changes).
- No stale `.gem` file exists in the working directory.
- The project gemspec exists and has been modified within the last 5 minutes.

Passing `--force` bypasses these verification checks and invokes `gem build`
immediately.

Options:

- `-f`, `--force`: Force build even if Git status is dirty, a stale gem
  package exists, or the gemspec has not been touched recently.

## BUMP

Wile bumps the project version number across `.version`, `lib/<project>.rb`,
`README.md`, and `<project>.gemspec`. Versions follow a date-based convention
of `major.minor.YYMMDD`:

    $ wile bump                     # Re-stamp build segment to today
    $ wile bump build               # Same as default
    $ wile bump minor               # Step minor version (e.g. 0.5 -> 0.6)
    $ wile bump major               # Step major version (e.g. 0.5 -> 1.0)

Subcommands:

- `build` (or no argument): Re-stamps the build segment with today's date
  as `%y%m%d`, keeping the major and minor version numbers unchanged.
- `minor`: Increments the minor version by 1 and updates the build segment
  to today's date.
- `major`: Increments the major version by 1, resets the minor version to 0,
  and updates the build segment to today's date.

The updated version is written to `.version` and substituted into the first
matching `\d+\.\d+\.\d+` pattern found in `lib/<project>.rb`, `README.md`, and
the project gemspec.

## COMPARE

Wile compares project files against the living template in `cache/`,
honoring `.wileignore`:

    $ wile compare                  # Compare all template files
    $ wile compare README           # Show diff for matching files
    $ wile compare lib/ test/       # Compare multiple paths

Markers indicate file status:

- `✓` (green): Project file is identical to the template.
- `Δ` (blue): Project file contains expected customizations (such as
  `lib/`, `bin/`, `man/`, `README.md`, `Gemfile`, and dotfiles).
- `✗` (red): Project file drifted from template outside expected changes.
- `# Missing:` (red): Template files absent from the project.

When invoked with one or more match patterns, `compare` displays unified
diff lines indented beneath each matching file. Discrepancies are
informational, so `compare` exits 0 on drift or missing files.

Arguments:

- `<match>...`: Optional patterns filtering files to compare and diff.

## CONTENT

Wile inspects Ruby source files, displaying class, module, and method
definitions alongside their line counts and referenced dependency calls:

    $ wile content lib/foo.rb       # Inspect method line counts and calls
    $ wile content lib/foo.rb --raw # Display raw line counts and definitions
    $ wile content lib/foo.rb --dump # Dump parse tree as S-expressions

Output details:

- **Method line counts**: Beside each method definition, Wile displays the
  number of lines in the method (in green). The count includes the `def` header
  and all body lines, excluding only the closing `end` keyword.
- **Referenced dependencies**: Indented lines beneath a method show calls
  and constants referenced within its body, color-coded by resolution.

Arguments and options:

- `<filename>+`: One or more Ruby source files to inspect.
- `--raw`: Display plain method line counts and definitions without color.
- `--dump`: Dump internal S-expression AST structure to stdout with source
  header on stderr.

## CP

Wile copies template files from the living template cache into the project
directory, keeping scaffolded files synchronized with upstream enhancements:

    $ wile cp                       # Copy all missing template files
    $ wile cp test                  # Copy template files matching pattern
    $ wile cp .rubocop.yml --force  # Overwrite existing project file
    $ wile cp --trace               # Show skipped and copied files

Template behavior:

- **ERB templates**: Template files ending in `.erb` are evaluated in the
  project context, replacing project placeholders and removing the `.erb`
  extension upon copying.
- **Safety**: Existing project files are skipped by default. Pass `--force`
  to overwrite existing files with fresh template copies.

Arguments and options:

- `<match>`: Optional pattern filtering which template files to copy.
- `-f`, `--force`: Overwrite existing files in the project.
- `-t`, `--trace`: Trace execution, displaying skipped files in grey and
  copied files in green.

## DEPENDENCIES

Wile scrapes Git-tracked Ruby files and `.irbrc` to detect and list the
project's Ruby gem and system-command dependencies:

    $ wile dependencies             # List project dependencies

Dependencies are partitioned into four sections:

- `## runtime ##`: Runtime Ruby gems resolved via `gem which`.
- `## development ##`: Development Ruby gems (from files matched by
  `.gemignore`).
- `## system-run ##`: Operating system commands executed at runtime.
- `## system-dev ##`: Operating system commands used during development.

Detection rules:

- **Gems**: Scraped from `require` and `autoload` statements in non-comment
  code, as well as `# wile: require '<gem>'` directives.
- **Commands**: Declared via ``# wile: os `<cmd>[,<cmd>...]` `` directives
  (audited against actual OS calls by `test/tc_comments`). Commands provided
  by the project's own `bin` directories are excluded. Versions are resolved
  via Wile's command version registry.

## DICTIONARY

Wile provides trigram-based spell checking across `README.md`, `bin/*`, and
`lib/**/*.rb` via `test/tc_dictionary`. Words not recognized by the trigram
model are compared against the `.dictionary` whitelist:

    $ wile dictionary               # Check spelling and prompt to update
    $ wile dictionary --check       # Check only; exit 1 on unrecognized words
    $ wile dictionary --yes         # Auto-accept new words into .dictionary

Options:

- `-c`, `--check`: Run in check-only mode without prompting.
- `-y`, `--yes`: Answer yes to confirmation prompt (auto-accept updates).

## GEMCHECK

Wile checks for missing gems in the currently running Ruby version compared to
installed versions managed by `rbenv`. By default, only the previous installed
version is searched; passing `--all` inspects all installed Ruby versions.

Major versions are tracked according to Semantic Versioning: for each gem in
the searched versions, each missing major version not currently installed is
reported with a pessimistic requirement (such as `~> 1`):

    $ wile gemcheck                 # Check against previous Ruby version
    $ wile gemcheck --all           # Check across all installed Rubies

If missing gems are found, Wile displays the current Ruby version, the searched
versions, and the missing gems, then prompts to install them with their
respective version constraints:

    Current Ruby version: 4.0.7
    Searching versions:   4.0.0
    Gems missing in current found in other versions:
      reverse_markdown (~> 3):  4.0.0
      solargraph (~> 0):  4.0.0
    Would you like to install them all? (Y/n)

Options:

- `-a`, `--all`: Search across all installed Ruby versions instead of only
  the previous version.

## GEMFILE

Wile generates a project `Gemfile` directly from dependencies. It
classifies gems into runtime and development groups based on `.gemignore`,
including the rubygems source and runtime/development gems:

    $ wile gemfile                  # Generate or update project Gemfile
    $ wile gemfile --dump           # Print generated Gemfile to stdout

The generated file follows standard Bundler syntax:

    source 'https://rubygems.org'
    ## runtime ##
    gem 'colorize'
    ## development ##
    gem 'reek'
    gem 'rubocop'

## HELP

Wile scrapes task documentation directly from the header comments of
task source files in `.wile/*.rb` and `lib/wile/tasks/*.rb`:

    $ wile help                     # Show help for help and list tasks
    $ wile help build               # Show detailed help for build task
    $ wile help order review        # Show help for multiple tasks

Arguments:

- `<task>...`: One or more task names or partial names to inspect. When
  omitted, Wile displays help for `help` and `list`.

## INFO

Wile displays project metadata, description, and dependency configuration
synthesized from project dotfiles, `README.md`, and gemspec specifications:

    $ wile info                     # Display project metadata and gems

Sections displayed:

- **Header**: Project name, version number, and author username.
- **Description**: Project summary extracted from the description section of
  `README.md`.
- **Files**: Complete listing of tracked project files packaged into the gem.
- **Executables**: Executables located under `bin/`.
- **Runtime gems**: Third-party gems and versions required at runtime.
- **Development gems**: Dependencies required during development and testing.

`wile info` takes no arguments and must be executed from the project root.

## INSTALL

Wile builds the project gem and installs it into the local Ruby environment
using `gem install --no-document --local`. If the current version is already
installed, it uninstalls it first before installing the newly built gem,
then cleans up the temporary `.gem` package file:

    $ wile install                  # Build and install gem locally
    $ wile install --force          # Bypass git cleanliness and gemspec checks

By default, Wile enforces that the Git working tree is clean, no leftover
`.gem` packages exist in the directory, and the gemspec has been updated
within the last 5 minutes. Passing `--force` bypasses these verification
checks.

Options:

- `-f`, `--force`: Force installation without requiring clean git status
  or up-to-date gemspec checks.

## LEXICON

Wile enforces vocabulary control across `lib/**/*.rb` using AST parsing in
`test/tc_lexicon`. Every method name, identifier, and symbol is tracked in
`.lexicon` to prevent unintended API drift and subtle typos:

    $ wile lexicon                  # Inspect vocabulary drift and prompt
    $ wile lexicon --check          # Check only; exit 1 on new vocabulary
    $ wile lexicon --yes            # Auto-accept new vocabulary into .lexicon

Options:

- `-c`, `--check`: Run in check-only mode without prompting.
- `-y`, `--yes`: Answer yes to confirmation prompt (auto-accept updates).

## LIST

Wile lists available built-in and custom tasks with optional pattern
filtering and multiple output formats:

    $ wile list                     # List all tasks with usage syntax
    $ wile list dict lex            # Filter tasks matching patterns
    $ wile list --format=name       # Print task names only
    $ wile list --format=dictionary # Print dictionary-style task summaries

Arguments and options:

- `<match>...`: Optional patterns filtering task names.
- `--format=WORD`: Output format (`USAGE`, `DICTIONARY`, `NAME`, or `CODE`).
  Defaults to `USAGE`.

Formats:

- **USAGE**: Formatted task usage header with brief description comment
  (default).
- **DICTIONARY**: Concise list in `+ <task>: <description>` format.
- **NAME**: Bare task names only, suitable for shell completion and scripts.
- **CODE**: Unformatted usage comment lines extracted from task source files.

## METHODS

Wile performs lightweight static analysis across tracked Ruby files under
`lib/` and classifies defined and called methods into seven categories:

    $ wile methods                  # Display all method categories
    $ wile methods Cache Info       # Filter results by regex patterns
    $ wile methods --name=unused    # Display only categories matching name
    $ wile methods Cache --name=un  # Combine pattern and category filters

Arguments and options:

- `<match>...`: Optional regex patterns filtering displayed method names.
- `--name=PATTERN`: Optional case-insensitive pattern selecting which
  category lists to display (e.g. `unused`, `undef`, `shared`).

Categories:

- **Undefined**: External method calls not resolved to a project definition,
  common Ruby/Object method, or skipped receiver. Standard library calls are
  marked with `☰` and `Object` methods with `◇`.
- **Implicit**: `.new` calls on project classes that have no explicit
  `initialize` method.
- **Unused**: Defined methods (including `attr_*` and `Struct` accessors)
  with no statically detected callers.
- **Independent**: Methods that do not depend on any other project methods.
- **Isolate**: Methods that are both unused and independent.
- **Shared**: Methods called from files other than the file defining them.
- **Reused**: Method names defined in more than one class or module
  (excluding `initialize`).

Receiver conventions:

- Duck-typed calls (e.g. `foo#bar` or chained `*#bar`) are matched against
  defined project method names to record dependencies.
- Receivers named `options`, `it`, or ending in a trailing underscore
  (e.g. `node_`, `sym_`) are skipped from **Undefined** when unresolved,
  allowing intentional opt-out for dynamic or third-party AST objects.

## MKDIR

Wile creates a new Ruby gem project directory scaffolded from the living
template in `cache/`:

    $ wile mkdir my_gem             # Create new project directory

Arguments:

- `<dirname>`: Exactly one argument specifying the new project directory
  name. Must contain only letters, numbers, underscores, or hyphens
  (`[a-zA-Z0-9_-]`).

Scaffolding steps:

1. **Safety Check**: Verifies that `<dirname>` does not already exist in the
   target path.
2. **Template Copy**: Copies the template structure from `cache/` into the
   new project directory.
3. **Template Evaluation**: Evaluates all `.erb` files (such as
   `README.md.erb`, `bin/project.erb`, and `lib/project.rb.erb`), substituting
   the project name, PascalCase module name, Git author credentials, year, and
   date.
4. **Path Renaming**: Renames template source and executable files (e.g.
   `bin/project` and `lib/project.rb`) to match the project name, and deletes
   the `.erb` templates.
5. **Git Initialization**: Initializes a new Git repository (`git init`) and
   installs template Git hooks (such as `.git/hooks/pre-commit`).

## NOTE

Wile scrapes project Ruby source files and prints every line containing
a `# NOTE` comment:

    $ wile note                     # Scrape NOTE comments in all Ruby files
    $ wile note order               # Scrape NOTE comments in matching files

Arguments:

- `<match>...`: Optional patterns filtering Ruby file paths. When omitted,
  all project Ruby files are inspected.

## NVIM

Wile opens the project's standard files in Neovim, ordered by internal
dependency rank (`README.md`, executable `bin/*` scripts, then `lib/**/*.rb`
in load order):

    $ wile nvim                     # Open all standard files in Neovim
    $ wile nvim tasks               # Open files matching "tasks"
    $ wile nvim --list              # List matching files without opening
    $ wile nvim tasks --list        # List files matching "tasks"

Arguments and options:

- `<match>...`: Optional patterns filtering file paths.
- `-l`, `--list`: Print file paths to stdout instead of launching Neovim.

## ORDER

Wile analyzes call dependencies and method line lengths within a Ruby
source file to suggest an optimal top-to-bottom method order. The
optimization minimizes the line distance between callers and their
dependencies (preferring callees above callers) and breaks ties with
alphabetical ordering:

    $ wile order lib/foo.rb         # Suggest method order using default (bcmv)
    $ wile order lib/foo.rb bprm    # Suggest order using best permutation
    $ wile order lib/foo.rb dump    # Dump method data and index as JSON
    $ wile order lib/foo.rb qc      # Check dependency integrity and cycles

When suggestions are found, Wile prints each method name alongside
movement indicators:

- `↑N` (arrow up): Method moved up by N positions from its original place.
- `↓N` (arrow down): Method moved down by N positions from its original place.

Wile exits 0 when the file is already in optimal order, or 1 when reordering
is suggested.

Sort methods:

- **bcmv** (default): Best combination move. Evaluates relocating any
  method to any position (insert and shift), committing the single best
  move per round until no move reduces total distance.
- **nswp**: Neighbor swap. Fast first-improvement pass that sweeps
  forward and backward through adjacent method pairs, swapping immediately
  upon any score improvement.
- **cswp**: Combination swap. First-improvement pass that tests all pairs
  `(i, j)` and swaps them immediately upon any score improvement.
- **bnswp**: Best neighbor swap. Evaluates all adjacent pairs `(i, i+1)`
  and commits the single best adjacent swap per round.
- **bcswp**: Best combination swap. Evaluates all possible pairs `(i, j)`
  across the file and commits the single best swap per round.
- **bprm**: Best permutation. Exhaustive search across a sliding window of
  7 methods (5,040 permutations per step) sweeping forward and backward
  until convergence. Reaches global optimum for files with <= 7 methods.

Special subcommands:

- **dump**: Print parsed method definitions, sizes, and dependency index
  as formatted JSON.
- **index**: Print method call-site line offsets for each dependency.
- **isolate**: Print methods that neither call nor are called by other
  methods in the file.
- **total**: Print the file's total valuation score with a detailed trace
  of alphabetical and dependency distances.
- **qc**: Quality check dependency symmetry and detect circular
  dependencies. Exits 65 (EX_DATAERR) if errors are found.

Arguments:

- `<filename>`: Path to the Ruby source file to analyze.
- `<sort-type|special>`: Optional sort algorithm or special subcommand.
  Defaults to `bcmv`.

## OSCHECK

Wile checks system commands known to Wile against the host operating
system and reports their installed versions. Probes are defined in Wile's
command version registry and support standard command-line flags, man pages,
and Fish plugins.

By default, Wile reports only commands that are installed on the host:

    $ wile oscheck                  # Report installed system commands

Passing `--all` audits all known commands, displaying installed commands with
their detected versions and missing commands with `-` in red. If any commands
are missing in `--all` mode, Wile exits with status 2 (`EX_STOP`):

    $ wile oscheck --all        # Audit all known commands (exit 2 if missing)

Options:

- `--all`: Audit all known commands, including missing commands, and exit 2
  (`EX_STOP`) if any command is missing.

## PUBLISH

Wile verifies project readiness, builds and pushes a new gem version to
RubyGems, archives the package, and records the release in Git:

    $ wile publish 0.7.261121       # Publish version 0.7.261121

Arguments:

- `<version>`: Exactly one version argument matching `X.Y.Z`
  (`/^\d+\.\d+\.\d+$/`), which must match `.version` and not already exist as
  a Git tag.

Pre-publish checks:

1. **Project Root**: Verifies required project root files are present.
2. **Version & Tag**: Verifies `<version>` matches `.version` and has not
   already been tagged in Git.
3. **Git & Gemspec**: Verifies `git status` is clean, no `.gem` file is
   present in the working directory, and the gemspec has been touched within
   the last 5 minutes.
4. **Test Suite**: Runs the full test suite (`Test.test!`) and aborts on any
   failure.

Release steps:

1. **Build & Push**: Builds `<project>-<version>.gem` and runs `gem push`.
   If `gem push` fails, the `.gem` file remains in the working directory for
   inspection.
2. **Archive**: Moves the `.gem` file into `pkg/` and appends a timestamp and
   `md5sum` entry to `History.txt`.
3. **Commit, Tag & Push**: Stages `History.txt`, commits with `--no-verify`
   (since tests already ran), creates an annotated Git tag for `<version>`,
   and runs `git push --follow-tags`.

## RECEIVERS

Wile scans Ruby source files under `lib/**/*.rb` with Prism and lists variable
and constant names whose assignments resolve to known built-in Ruby receiver
types:

    $ wile receivers                # List variables and constants by type

Detected types:

- **Array**: Array literals (`[...]`, `%w[...]`, `%i[...]`), `Array.new`,
  `Array[...]`, and `Array(...)`.
- **Float**: Float literals and `Float(...)`.
- **Hash**: Hash literals (`{...}`), `Hash.new`, `Hash[...]`, and `Hash(...)`.
- **Integer**: Integer literals and `Integer(...)`.
- **Set**: `Set.new` and `Set[...]`.
- **String**: String and interpolated string literals, `String.new`, and
  `String(...)`.
- **Time**: `Time.new`, `Time.now`, `Time.at`, `Time.utc`, `Time.gm`,
  `Time.local`, `Time.mktime`, `Time.parse`, `Time.strptime`, and
  `Time.iso8601`.

Assignments include local, instance, class, global, and constant writes (`=`
and `||=`), unwrapping trailing `.freeze` calls. Empty type tables are
omitted.

## REVIEW

Wile interactively reviews project files using `content`, `order`, `reek`,
and `rubocop`. By default, it pauses after each file; passing `--all` enables
auto-advance mode, advancing through files that pass all checks and stopping
only when an issue or offense is detected.

    $ wile review                   # Review all lib files interactively
    $ wile review --all             # Auto-advance, stopping only on errors
    $ wile review gemcheck          # Filter to files matching gemcheck
    $ wile review --only=rubocop    # Run only rubocop check
    $ wile review --strict          # Use strict linter configurations

Arguments:

- `<target>`: Optional file path, directory path, or regex pattern filtering
  the files to review. When omitted, all project files in `lib/` are reviewed.

Options:

- `-a`, `--all`: Auto-advance through passing files, stopping only on errors.
- `-s`, `--strict`: Use strict linter configurations (`.reek-strict.yml` and
  `.rubocop-strict.yml`).
- `--only=CSV`: Comma-separated list of checks to run (`content`, `order`,
  `reek`, `rubocop`).

## RUBY

Wile lists all Ruby files in the project tracked by Git, including `.rb` source
files and executable scripts with a Ruby shebang:

    $ wile ruby                     # List all project Ruby files
    $ wile ruby tasks               # Filter files matching tasks

Arguments:

- `<match>...`: Optional patterns filtering file paths.

## SCORE

Wile scores Ruby files using Prism by counting code words (keywords,
identifiers, constants, labels, and literals treated as single words) and
folding counts across three cognitive-chunking levels: line, section
(enclosing module, class, or method), and file.

    $ wile score lib/wile/run.rb                   # Score a single file
    $ wile score lib/wile/*.rb                     # Score files with total
    $ wile score lib/wile/*.rb --context=5         # Chunk with context 5

Arguments and options:

- `<file>...`: One or more Ruby file paths to score.
- `--context=INTEGER`: Chunk size subtracted at each level (default `0`,
  minimum `1` per level).

Scoring:

1. **Line**: Each code line contributes `max(words - context, 1)` to its
   enclosing section label (matching `wile content` scopes).
2. **Section**: Each section contributes `max(section_sum - context, 1)`.
3. **File**: The file score is `max(file_sum - context, 1)`.

When multiple files are given, a right-aligned `"Total"` row is appended
(also chunked: `max(total_sum - context, 1)`).

## TC

Wile discovers and lists test cases located in `test/tc_*`:

    $ wile tc                       # List project custom unit tests
    $ wile tc wile                  # List Wile template quality gates
    $ wile tc all                   # List project and Wile tests
    $ wile tc all --raw             # Suppress headers and spaces
    $ wile tc help                  # Filter project tests matching "help"
    $ wile tc all rubo              # Filter across all tests

Arguments and options:

- `<scope>`: Optional target category: `project` (default), `wile`
  (template quality gates), or `all` (both categories).
- `<match>...`: Optional patterns filtering test file paths.
- `-r`, `--raw`: Suppress section headings and blank lines in `all` scope
  for piping to other commands.

When listing `project` tests, domain unit tests corresponding to ranked
`lib/` files (following the `tc_ut_<module>` convention) are listed first
in rank order, followed by any remaining custom unit tests. When `all` is
selected without `--raw`, tests are grouped under `# Project:` and
`# Wile:` headings.

## TESTING

Wile executes project test suites located in `test/**/tc_*`. The `test`
task supports targeted filtering by test file and test method name:

    $ wile test                     # Run all test suites
    $ wile test --batch             # Run tests in parallel batch mode
    $ wile test usage               # Run test files matching "usage"
    $ wile test usage init          # Run test methods matching "init"
    $ wile test --list              # List matching test files only
    $ wile test -q                  # Fault-only output (suppress dots)

Arguments and options:

- `<filematch>`: Optional pattern filtering test file paths.
- `<methodmatch>`: Optional pattern filtering test method names.
- `--batch`: Run tests concurrently in a thread pool, suppressing output.
- `-l`, `--list`: Print matching test files without running them.
- `-q`, `--quiet`: Run with fault-only progress style.

## TODO

Wile displays project tasks from `TODO.md` or scrapes `# TODO` comments
from Ruby source files:

    $ wile todo                     # Display TODO.md items
    $ wile todo order               # Scrape TODO comments in matching files
    $ wile todo .                   # Scrape TODO comments across all files

When invoked without arguments, Wile displays `TODO.md` formatted with
`colora`. When invoked with one or more match patterns, Wile inspects
project Ruby files matching the patterns and prints their `# TODO` comments.

Arguments:

- `<match>...`: Optional patterns filtering Ruby file paths. When omitted,
  `TODO.md` is displayed.

## UPDATE

Wile synchronizes and regenerates project metadata files, keeping the
`README.md` version, copyright notice, active console output blocks,
gemspec specification, and man page documentation in sync:

    $ wile update                   # Update README, gemspec, and man page
    $ wile update README            # Update only README.md
    $ wile update gemspec           # Update only <project>.gemspec
    $ wile update man               # Update only man page roff files
    $ wile update --force           # Update despite uncommitted git changes

When updating `README.md`, Wile synchronizes the first version number with the
current project version, updates the copyright year and author, and refreshes
any active console blocks. Active console blocks are `console` code blocks
whose first line begins with `$ <project> ` and ends with ` #>>`. When
`bin/<project>` exists, Wile executes the command and replaces the block
contents with the latest command output.

When updating the gemspec, Wile regenerates `<project>.gemspec` from Git
tracked files, runtime dependencies, development dependencies, and the
summary and description parsed from `README.md`.

When updating man pages, Wile compiles `man/<project>.md` to
`man/<project>.1` using `pandoc` if available.

By default, Wile requires a clean Git working tree before applying updates.
If changes are generated, Wile displays a git diff of the modified targets
and prompts to verify the changes.

Arguments:

- `[README|gemspec|man]`: Optional target file to update. When omitted, all
  three targets are updated.

Options:

- `-f`, `--force`: Proceed with updates even if the Git working tree has
  uncommitted changes.

## OPTIONS DICTIONARY

Wile maintains a canonical dictionary of CLI options and conventions.
When invoked with one or more options and no task, Wile queries this
dictionary:

    $ wile --format=json
    --format=json
      Description: Output format
      Pattern:     WORD (/\A[\w-]+\z/)
      Commands:    rubocop, reek, cucumber

For each flag, the dictionary reports:

- **Description**: The standard purpose of the flag.
- **Pattern**: The type name and regular expression (for flags taking a
  value).
- **Commands**: Established tools or tasks that use the flag.

Both active task flags and reserved flags for custom tasks can be
inspected. If an unrecognized flag is passed or an option value fails
pattern validation, an error is reported.

## SEE ALSO

`ruby`(1), `fish`(1), `tmux`(1)
