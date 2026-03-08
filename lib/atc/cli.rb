# frozen_string_literal: true

require 'thor'
require_relative 'version'

module Atc
  class CLI < Thor
    desc 'version', 'Print the atc version'
    def version
      puts Atc::VERSION
    end
  end
end
