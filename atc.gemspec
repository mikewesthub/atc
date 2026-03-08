# frozen_string_literal: true

require_relative 'lib/atc/version'

Gem::Specification.new do |spec|
  spec.name = 'atc'
  spec.version = Atc::VERSION
  spec.authors = ['Mike West']
  spec.email = ['mikewesthub@github.com']

  spec.summary = 'A command-line interface for your agents to access APIs.'
  spec.description = 'A command-line interface for atc.'
  spec.homepage = 'https://github.com/mikewesthub/atc'
  spec.license = 'MIT'
  spec.required_ruby_version = '>= 3.3.0'

  spec.metadata['homepage_uri'] = spec.homepage
  spec.metadata['source_code_uri'] = spec.homepage
  spec.metadata['changelog_uri'] = "#{spec.homepage}/blob/main/CHANGELOG.md"
  spec.metadata['rubygems_mfa_required'] = 'true'

  spec.files = Dir.chdir(__dir__) do
    `git ls-files -z`.split("\x0").reject do |f|
      (File.expand_path(f) == __FILE__) ||
        f.start_with?('spec/', '.git', '.rubocop')
    end
  end
  spec.bindir = 'exe'
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ['lib']

  spec.add_dependency 'thor', '~> 1.3'
end
