# frozen_string_literal: true

require "json"
require "pricebell"

client = PriceBell::Client.new # reads PRICEBELL_API_KEY
response = client.search_google_shopping(query: "airpods pro 2")
puts JSON.pretty_generate(response.data)
