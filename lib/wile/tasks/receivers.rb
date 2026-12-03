# frozen_string_literal: true

# ## wile receivers ##
# Lists variable and constant names assigned to known Ruby types in lib/**/*.rb.
# Usage:
#   wile receivers # list variable and constant names by receiver type
module Wile
  # This file is loaded upon a :receivers task request.
  class Tasks
    using WileRefinements

    RECEIVERS_USAGE = ['Takes no arguments.', 0, Set[]].freeze

    # :reek:UtilityFunction
    def receivers(options)
      Utilities.project_root? do |missing|
        raise "NOINPUT: Missing root files: #{missing.join(', ')}"
      end
      Usage.new(options, *RECEIVERS_USAGE)
      Receivers.new.scan.each { |type, list| display_receivers(type, list) }
    end

    private

    # :reek:UtilityFunction
    def display_receivers(type, list)
      return if list.empty?

      puts "## #{type} ##".blue
      list.display
      puts
    end
  end
end
