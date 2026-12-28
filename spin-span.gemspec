# frozen_string_literal: true

require_relative "lib/spin_span"

Gem::Specification.new do |spec|
  spec.name = "spin-span"
  spec.version = SpinSpan::VERSION
  spec.authors = ["SpinSpan contributors"]
  spec.summary = "about(90).days.ago without a monkey patch, for CRuby and Spinel"
  spec.description = "Chainable time spans with no core class touched, after Konstantin Haase's " \
                     "unpatched. No dependencies. Compiles natively with Spinel."
  spec.license = "MIT"
  spec.homepage = "https://github.com/rubyspins/spin-span"
  spec.metadata = { "changelog_uri" => "https://github.com/rubyspins/spin-span/blob/main/CHANGELOG.md",
                   "source_code_uri" => "https://github.com/rubyspins/spin-span",
                   "rubygems_mfa_required" => "true" }
  spec.required_ruby_version = ">= 3.2"

  # Explicit file list works before the first git commit and ships both require spellings.
  spec.files = [
    "CHANGELOG.md",
    "LICENSE",
    "README.md",
    "spin.toml",
    "spin-span.rb",
    "spin_span.rb",
    *Dir.glob("lib/**/*.rb", base: __dir__).sort,
    *Dir.glob("sig/**/*.rbs", base: __dir__).sort
  ].uniq
  spec.require_paths = ["lib"]
  # rbs -I sig validate checks the signatures in sig/ (bin/verify runs it).
  spec.add_development_dependency "rbs", ">= 3.4", "< 5"
end
