# frozen_string_literal: true

require 'thor'
require_relative 'version'
require_relative 'web'

module Atc
  class CLI < Thor
    desc 'version', 'Print the atc version'
    def version
      puts Atc::VERSION
    end

    Web.api_list.keys.each do |api|
      desc "#{api}", "Make calls to #{api}"
      define_method("#{api}") do
        puts "You hit #{api} endpoint!"
      end
    end
  end
end
