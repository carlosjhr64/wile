# frozen_string_literal: true

# Wile namespace.
module Wile
  # Scans Ruby source files with Prism for variable and constant assignments
  # whose RHS resolves to a known built-in receiver type.
  class Receivers
    TYPES = {
      Array: [[Prism::ArrayNode], %i[new []]],
      Float: [[Prism::FloatNode], []],
      Hash: [[Prism::HashNode], %i[new []]],
      Integer: [[Prism::IntegerNode], []],
      Set: [[], %i[new []]],
      String: [[Prism::StringNode, Prism::InterpolatedStringNode], %i[new]],
      Time: [[], %i[new now at utc gm local mktime parse strptime iso8601]]
    }.freeze

    WRITE_NODES = [
      Prism::LocalVariableWriteNode, Prism::LocalVariableOrWriteNode,
      Prism::InstanceVariableWriteNode, Prism::InstanceVariableOrWriteNode,
      Prism::ClassVariableWriteNode, Prism::ClassVariableOrWriteNode,
      Prism::GlobalVariableWriteNode, Prism::GlobalVariableOrWriteNode,
      Prism::ConstantWriteNode, Prism::ConstantOrWriteNode
    ].freeze

    PATH_NODES = [
      Prism::ConstantPathWriteNode, Prism::ConstantPathOrWriteNode
    ].freeze

    private_constant :WRITE_NODES, :PATH_NODES

    def initialize(files = Dir.glob('lib/**/*.rb'))
      @files = files
      @found = TYPES.keys.to_h { [it, []] }
    end

    def self.const_match?(node, type)
      return false unless node.is_a?(Prism::ConstantReadNode) ||
                          (node.is_a?(Prism::ConstantPathNode) && !node.parent)

      node.name == type
    end

    def self.ctor_call?(node, type, ctors)
      return false unless node.is_a?(Prism::CallNode)

      recv = node.receiver
      name = node.name
      return name == type unless recv

      const_match?(recv, type) && ctors.include?(name)
    end

    def self.unwrap_freeze(node)
      return node unless node.is_a?(Prism::CallNode) && node.name == :freeze

      node.receiver || node
    end

    def self.classify(node)
      value = unwrap_freeze(node)
      TYPES.each do |type, (ast_classes, ctors)|
        return type if ast_classes.any? { value.is_a?(it) } ||
                       ctor_call?(value, type, ctors)
      end
      nil
    end

    def self.write_name(node)
      case node
      when *WRITE_NODES then node.name.to_s
      when *PATH_NODES then node.target.name.to_s
      end
    end

    def scan
      @files.each { walk(Prism.parse_file(it).value) }
      @found.transform_values { it.uniq.sort }
    end

    def scan_source(source)
      walk(Prism.parse(source).value)
      @found.transform_values { it.uniq.sort }
    end

    private

    def walk(node)
      record(node)
      node.compact_child_nodes.each { walk(it) }
    end

    def record(node)
      name = Receivers.write_name(node)
      return unless name

      type = Receivers.classify(node.value)
      @found[type] << name if type
    end
  end
end
