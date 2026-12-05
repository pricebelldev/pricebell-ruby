# PriceBell Ruby SDK

The official Ruby SDK for the [PriceBell](https://www.pricebell.dev) Google Shopping price tracking API.

Track Google Shopping prices in 33 countries with a scheduled watchlist, price history, sellers, cross-country comparison and alerts.

The SDK exposes **14 methods**, one per documented endpoint, plus `clear_target_price` and a generic `request`. It only uses the Ruby standard library.

## Requirements

- Ruby 3.1 or newer

## Installation

```sh
gem install pricebell
```

Or in your `Gemfile`:

```ruby
gem "pricebell"
```

## Get your API key

[Sign up for PriceBell](https://www.pricebell.dev/signup) or sign in, then copy your API key from the [dashboard](https://www.pricebell.dev/app). The client reads `ENV["PRICEBELL_API_KEY"]` when no key is passed.

## Quick start

```ruby
require "pricebell"

client = PriceBell::Client.new(api_key: ENV.fetch("PRICEBELL_API_KEY"))
response = client.search_google_shopping(query: "airpods pro 2")
puts response.data
```

Keyword arguments use the parameter names of the [API reference](https://www.pricebell.dev/docs). Unknown names raise `PriceBell::SerializationError`; use `request` for undocumented parameters.

## HTTP methods

Each method uses the HTTP verb of its endpoint. `GET` and `DELETE` send parameters in the query string; `POST` and `PATCH` send them as a JSON body, except `wait` on `/products/{id}/check`, which stays in the query string. `nil` values are never sent, so `update_product(target_price: nil)` leaves the target price as it is; `client.clear_target_price(id: product_id)` removes it (it sends `PATCH /products/{id}` with `{"target_price": null}`).

`nil` values are omitted, `false` and `0` are sent, and arrays repeat the parameter name.

## Any endpoint

```ruby
response = client.request("GET", "/account")
```

## Errors

```ruby
begin
  client.search_google_shopping(query: "airpods pro 2")
rescue PriceBell::APIError => e
  warn "HTTP #{e.status}: #{e.message}"
end
```

| Error | When |
| --- | --- |
| `PriceBell::ConfigurationError` | Missing API key, invalid options or unsupported method. |
| `PriceBell::SerializationError` | A required parameter is missing, unknown or can't be sent. |
| `PriceBell::TransportError` | Network failure or timeout. |
| `PriceBell::APIError` | Non-2xx status (`status`, `error_code`, `error_message`, `response_body`, `raw_response`). `error_code` is the API's `error.code`, such as `"rate_limited"` or `"product_limit"`, or `nil` when the body has none. |
| `PriceBell::ResponseDecodingError` | A success response could not be decoded. |

All of them inherit from `PriceBell::Error`.

## Retries

Requests are retried up to 3 times after a network error, a `408`, `500`, `502`, `503` or `504`. Other statuses, such as `400`, `401`, `402`, `404` or `429`, and client-side timeouts are not retried: the API's rate limits last until the hour (or the day) is over, and on the free plan every retry would count as a request. The delay starts at 1 second and grows 1.5× per retry (capped at 30 seconds); a `Retry-After` header wins.

```ruby
client = PriceBell::Client.new(max_retries: 5, retry_delay: 0.5)
client.search_google_shopping(query: "airpods pro 2", request_options: { max_retries: 0 }) # one request without retries
```

## Batch requests

`batch` runs the block for every item on 10 threads (`concurrency:`) and returns one `BatchResult` per item, in input order. A failing item never stops the others.

```ruby
inputs = ["airpods pro 2", "nintendo switch 2", "dyson v15"]
results = client.batch(inputs, concurrency: 5) { |value| client.search_google_shopping(query: value) }
results.each do |result|
  if result.ok?
    puts result.value.data
  else
    warn "#{inputs[result.index]}: #{result.error.message}"
  end
end
```

| Constant | Default | Description |
| --- | --- | --- |
| `PriceBell::Client::DEFAULT_CONCURRENCY` | `10` | Tasks run at the same time by batch |
| `PriceBell::Client::DEFAULT_TIMEOUT` | `120` | Request timeout (seconds) |
| `PriceBell::Client::MAX_RETRIES` | `3` | Retry attempts after a network error, a 408/5xx |
| `PriceBell::Client::RETRY_BACKOFF_FACTOR` | `1.5` | Exponential backoff multiplier |
| `PriceBell::Client::DEFAULT_RETRY_DELAY` | `1.0` | Delay before the first retry (seconds) |

## Timeouts and custom transports

```ruby
client = PriceBell::Client.new(timeout: 60) # seconds, default 120
client.search_google_shopping(query: "airpods pro 2", request_options: { timeout: 30 })
```

A transport is any object with `call(method:, url:, headers:, body:, timeout:)` returning `[status, headers, body]`; the default is `PriceBell::NetHTTPTransport`.

## Endpoints

14 methods, generated from the [OpenAPI document](https://www.pricebell.dev/openapi.json).

| Method | HTTP | Description |
| --- | --- | --- |
| `check_product` | POST `/products/{id}/check` | Asks for a check right away (1 credit), at most once per 5 minutes; earlier calls return the product unchanged. A paused product has to be… |
| `compare_regions` | GET `/products/{id}/compare` | The same product tracked in several countries, cheapest first: each country's local price, the price converted into the comparison's curren… |
| `clear_target_price` | PATCH `/products/{id}` | Removes the target price: sends `{"target_price": null}`, which `update_product` cannot since `nil` values are omitted. |
| `delete_product` | DELETE `/products/{id}` | Removes the product and its price history. |
| `get_account` | GET `/account` | Your plan, the credits left (monthly allowance and packs), how many products you track and the credits they use per month, the credits each… |
| `get_google_product_history` | GET `/history` | Every price PriceBell read for a product ID on a marketplace over the period, whoever tracks it, oldest first, with the lowest, highest and… |
| `get_product` | GET `/products/{id}` | The product's latest state and every price read of the period, oldest first. The history covers every read of this product ID on this marke… |
| `get_sellers` | GET `/products/{id}/sellers` | The sellers of a tracked product at its latest check, cheapest first: each offer that is the product as sold new (accessories, used, refurb… |
| `leave_comparison` | DELETE `/products/{id}/compare` | The product leaves its comparison and stays tracked on its own. |
| `list_products` | GET `/products` | Your watchlist, newest first, with each product's latest state and its recent prices (trend). Filter with google_product_id (and marketplac… |
| `search_google_shopping` | GET `/search` | Google Shopping search results (sponsored included), to find the product ID of a product. Free, limited to 30 searches per hour. |
| `track_in_regions` | POST `/products/{id}/compare` | Tracks the same product in other countries, each one a product of your watchlist (its own checks and credits, within your plan's product li… |
| `track_product` | POST `/products` | Adds a product ID or a Google Shopping link to your watchlist. A product ID alone works only for a product PriceBell already knows in that… |
| `update_comparison` | PATCH `/products/{id}/compare` | The currency prices are converted into, and the "cheaper in another country" alert: an email (and chat channels) when another country's con… |
| `update_product` | PATCH `/products/{id}` | Target price, drop alerts, check interval, or pause. Send only what changes. On the free plan, alerts (price drop, offered again, target pr… |

## All PriceBell SDKs

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@pricebell/sdk`](https://www.npmjs.com/package/@pricebell/sdk) | `npm install @pricebell/sdk` |
| Python | [`pricebell`](https://pypi.org/project/pricebell/) | `pip install pricebell` |
| Go | [`pricebell-go`](https://pkg.go.dev/github.com/pricebelldev/pricebell-go) | `go get github.com/pricebelldev/pricebell-go` |
| .NET | [`PriceBell`](https://www.nuget.org/packages/PriceBell) | `dotnet add package PriceBell` |
| Ruby | [`pricebell`](https://rubygems.org/gems/pricebell) | `gem install pricebell` |
| PHP | [`pricebell/sdk`](https://packagist.org/packages/pricebell/sdk) | `composer require pricebell/sdk` |
| Java | [`pricebell-java`](https://github.com/pricebelldev/pricebell-java) | build from source, see its README |
| CLI | [`@pricebell/cli`](https://www.npmjs.com/package/@pricebell/cli) | `npm install -g @pricebell/cli` |
| MCP server | [`@pricebell/mcp`](https://www.npmjs.com/package/@pricebell/mcp) | `npx -y @pricebell/mcp` |

## Trademarks

Google and Google Shopping are trademarks of Google LLC. PriceBell is not affiliated with, endorsed or sponsored by Google.

## License

MIT — see [LICENSE](LICENSE).
