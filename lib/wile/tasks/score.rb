# frozen_string_literal: true

# ## wile score ##
# Scores Ruby files by 3-level cognitive chunking (line, section, file).
# Options:
#   --context=INTEGER  Chunk size subtracted at each level (minimum 1)
# Usage:
#   wile score <file>... [--context=N] # score Ruby files by code-word chunks
module Wile
  # This file is loaded upon a :score task request.
  class Tasks
    SCORE_USAGE = [
      'Takes one or more files, and optional --context=INTEGER.',
      (1..),
      Set['context']
    ].freeze

    # :reek:UtilityFunction
    def score(options)
      files = Usage.new(options, *SCORE_USAGE).args
      Scorer.new(files, options.context || 0).run
    end
  end

  # Counts code-word tokens in Ruby files using Prism.
  # rubocop:disable-next Style/ClassAndModuleChildren
  class Tasks::Scorer
    WORD_TYPES = Set[
      :IDENTIFIER,
      :METHOD_NAME,
      :CONSTANT,
      :INSTANCE_VARIABLE,
      :CLASS_VARIABLE,
      :GLOBAL_VARIABLE,
      :LABEL,
      :STRING_BEGIN,
      :HEREDOC_START,
      :REGEXP_BEGIN,
      :XSTRING_BEGIN,
      :PERCENT_LOWER_W,
      :PERCENT_UPPER_W,
      :PERCENT_LOWER_I,
      :PERCENT_UPPER_I
    ].freeze

    WORD_PREFIXES = %w[KEYWORD_ INTEGER FLOAT].freeze

    def self.word_token?(type)
      WORD_TYPES.include?(type) || WORD_PREFIXES.any? { type.start_with?(it) }
    end

    def self.word_counts(tokens)
      lines = tokens.filter_map do |token, _|
        token.location.start_line if word_token?(token.type)
      end
      lines.tally
    end

    def self.line_data(file)
      ast, tokens = Prism.parse_lex_file(file).value
      labels = Labeler.new.label(ast)
      word_counts(tokens).each_with_object({}) do |(line, count), data|
        data[line] = { count:, label: labels[line] }
      end
    end

    def self.report(counts)
      width = counts.map { it.first.to_s.length }.max
      counts.each { |count, file| printf "%#{width}d %s\n", count, file }
    end

    def score_file(file)
      sections = Hash.new(0)
      self.class.line_data(file).each_value do |data|
        sections[data[:label]] += chunk(data[:count])
      end
      chunk(sections.values.sum { chunk(it) })
    end

    def run
      counts = @files.map { [score_file(it), it] }
      counts << [chunk(counts.sum(&:first)), '"Total"'] if counts.size > 1
      self.class.report(counts)
    end

    def initialize(files, context = 0)
      @files = files
      @context = context
      validate_files
    end

    private

    def chunk(value) = [value - @context, 1].max

    def validate_files
      @files.each do |file|
        raise "NOINPUT: Not a file: #{file}" unless File.file?(file)
      end
    end
  end

  # Maps Ruby source line numbers to enclosing module/class/method labels.
  # rubocop:disable-next Style/ClassAndModuleChildren
  class Tasks::Scorer::Labeler < Prism::Visitor
    CONST_NODES = [Prism::ConstantReadNode, Prism::ConstantPathNode].freeze
    private_constant :CONST_NODES

    def initialize
      super
      @scope = []
      @labels = Hash.new('')
    end

    def label(ast)
      ast.accept(self)
      @labels
    end

    def visit_module_node(node)
      name = node.constant_path.slice.delete_prefix('::')
      with_scope(name, node) { super }
    end
    alias visit_class_node visit_module_node

    def visit_singleton_class_node(node)
      with_scope('.', node) { super }
    end

    def visit_def_node(node)
      receiver = node.receiver
      return super if receiver && !receiver.is_a?(Prism::SelfNode) &&
                      !CONST_NODES.include?(receiver.class)

      paint(node, def_label(node.name_loc.slice, receiver))
      super
    end

    private

    def with_scope(name, node)
      @scope.push(name)
      paint(node, scope_str)
      yield
    ensure
      @scope.pop
    end

    def paint(node, text)
      loc = node.location
      (loc.start_line..loc.end_line).each { @labels[it] = text }
    end

    def scope_str = @scope.reject { it == '.' }.join('::')

    def def_label(name, receiver)
      dot = receiver || @scope.last == '.' ? '.' : '#'
      "#{def_scope(receiver)}#{dot}#{name}"
    end

    def def_scope(receiver)
      return scope_str unless CONST_NODES.include?(receiver.class)

      named = receiver.slice.delete_prefix('::')
      return scope_str if scope_str.split('::').last == named
      return named if scope_str.empty? || named.start_with?(scope_str)

      "#{scope_str}::#{named}"
    end
  end
  Tasks::Scorer.private_constant :Labeler
  Tasks.private_constant :Scorer
end
