# frozen_string_literal: true

require_relative "lib/pricebell/version"

Gem::Specification.new do |spec|
  spec.name = "pricebell"
  spec.version = PriceBell::VERSION
  spec.authors = ["PriceBell"]
  spec.email = ["contact@pricebell.dev"]

  spec.summary = "Official Ruby SDK for the PriceBell Google Shopping price tracking API."
  spec.description = "Track Google Shopping prices in 33 countries with a scheduled watchlist, price history, sellers, cross-country comparison and alerts."
  spec.homepage = "https://www.pricebell.dev"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.1"

  spec.metadata = {
    "bug_tracker_uri" => "https://github.com/pricebelldev/pricebell-ruby/issues",
    "documentation_uri" => "https://www.pricebell.dev/docs",
    "homepage_uri" => spec.homepage,
    "rubygems_mfa_required" => "true",
    "source_code_uri" => "https://github.com/pricebelldev/pricebell-ruby"
  }

  spec.files = Dir["LICENSE", "README.md", "examples/**/*", "lib/**/*.rb", "sig/**/*.rbs"]
  spec.require_paths = ["lib"]
end
