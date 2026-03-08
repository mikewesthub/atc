# frozen_string_literal: true

require 'atc/cli'

RSpec.describe Atc::CLI do
  describe 'version' do
    it 'prints the version number' do
      expect { Atc::CLI.start(%w[version]) }.to output("#{Atc::VERSION}\n").to_stdout
    end
  end
end
