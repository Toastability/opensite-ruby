# frozen_string_literal: true

require_relative "lib/opensite-ruby/version"

Gem::Specification.new do |spec|
  spec.name = "opensite-ruby"
  spec.version = OpensiteRuby::VERSION
  spec.authors = ["DashTrack Dev Team"]
  spec.email = ["dev@dashtrack.com"]

  spec.summary = "Abstracted library for the Opensite Ruby on Rails applications"
  spec.description = "Opensite Ruby on Rails applications tooling"
  spec.homepage = "https://github.com/Toastability/opensite-ruby"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.3.9"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  spec.files = Dir.chdir(__dir__) do
    `git ls-files -z`.split("\x0").reject do |f|
      (File.expand_path(f) == __FILE__) ||
        f.start_with?(*%w[bin/ test/ spec/ features/ .git .github appveyor Gemfile])
    end
  end

  spec.require_paths = ["lib"]
end
