# frozen_string_literal: true

require "pricebell"

client = PriceBell::Client.new # reads PRICEBELL_API_KEY
begin
  response = client.request("GET", "/account")
  puts response.data if response.json?
rescue PriceBell::APIError => e
  warn "HTTP #{e.status}: #{e.message}"
end
