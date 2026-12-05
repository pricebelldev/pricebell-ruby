# frozen_string_literal: true

# Generated from the PriceBell OpenAPI document. Do not edit by hand.

module PriceBell
  # One method per documented endpoint. Mixed into {Client}.
  module Operations
    # Check the price now. Asks for a check right away (1 credit), at most once per 5 minutes; earlier calls return the product unchanged. A paused product has to be resumed first. The check runs in the background; with wait=true the answer waits for it. Read last_e…
    #
    # +POST /products/{id}/check+
    #
    # @param id [String] (required) product_id returned when the product was added
    # @param wait [Boolean] Answer once the check is done (up to 45 seconds)
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def check_product(request_options: nil, **params)
      call_operation("check_product", params, request_options)
    end

    # Compare a product across countries. The same product tracked in several countries, cheapest first: each country's local price, the price converted into the comparison's currency, and how much dearer it is than the cheapest (gap_percent). home is the country the comparison st…
    #
    # +GET /products/{id}/compare+
    #
    # @param id [String] (required) product_id of any of the compared products
    # @param currency [String] Currency the prices are converted into; the comparison keeps the last one chosen (EUR or USD at first, after the account's language)
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def compare_regions(request_options: nil, **params)
      call_operation("compare_regions", params, request_options)
    end

    # Stop tracking a product. Removes the product and its price history.
    #
    # +DELETE /products/{id}+
    #
    # @param id [String] (required) product_id returned when the product was added
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def delete_product(request_options: nil, **params)
      call_operation("delete_product", params, request_options)
    end

    # Plan and remaining credits. Your plan, the credits left (monthly allowance and packs), how many products you track and the credits they use per month, the credits each alert email costs, the days of history you can read and, on the free plan, the API and MCP requests…
    #
    # +GET /account+
    #
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def get_account(request_options: nil, **params)
      call_operation("get_account", params, request_options)
    end

    # Price history of any product ID. Every price PriceBell read for a product ID on a marketplace over the period, whoever tracks it, oldest first, with the lowest, highest and average of those prices. A price the store gave in another currency than the marketplace's isn't pa…
    #
    # +GET /history+
    #
    # @param google_product_id [String] (required) Google Shopping product ID (the catalogid in a Google Shopping link)
    # @param marketplace [String] Country whose Google Shopping results are read, in its currency, e.g. us (US): us (USD), gb (GBP), fr (EUR), de (EUR), es (EUR), it (EUR), nl (EUR), be (EUR), at (EUR), ch (CHF), ie (EUR), pt (EUR),…
    # @param days [Integer] History period in days. The free plan reads the last 30: history_days says which period was returned.
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def get_google_product_history(request_options: nil, **params)
      call_operation("get_google_product_history", params, request_options)
    end

    # Get a product and its price history. The product's latest state and every price read of the period, oldest first. The history covers every read of this product ID on this marketplace, including those made before you added it, so a product added today can come with months of p…
    #
    # +GET /products/{id}+
    #
    # @param id [String] (required) product_id returned when the product was added
    # @param days [Integer] History period in days. The free plan reads the last 30: history_days says which period was returned.
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def get_product(request_options: nil, **params)
      call_operation("get_product", params, request_options)
    end

    # Get a product's sellers. The sellers of a tracked product at its latest check, cheapest first: each offer that is the product as sold new (accessories, used, refurbished and rental offers, copies and multipacks are left out by the check), who sells it, its price a…
    #
    # +GET /products/{id}/sellers+
    #
    # @param id [String] (required) product_id
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def get_sellers(request_options: nil, **params)
      call_operation("get_sellers", params, request_options)
    end

    # Take a product out of its comparison. The product leaves its comparison and stays tracked on its own.
    #
    # +DELETE /products/{id}/compare+
    #
    # @param id [String] (required) product_id of any of the compared products
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def leave_comparison(request_options: nil, **params)
      call_operation("leave_comparison", params, request_options)
    end

    # List tracked products. Your watchlist, newest first, with each product's latest state and its recent prices (trend). Filter with google_product_id (and marketplace) to know if a product is tracked, or with filter to get the same lists as the app's tabs.
    #
    # +GET /products+
    #
    # @param google_product_id [String] Only this product ID
    # @param marketplace [String] Only this Google Shopping store
    # @param filter [String] Only the products of one of the app's watchlist filters. all: Every tracked product (default). drops: Cheaper now than when the product was added. target: At or below its target price. out_of_stock:…
    # @param page [Integer] Page number
    # @param limit [Integer] Products per page
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def list_products(request_options: nil, **params)
      call_operation("list_products", params, request_options)
    end

    # Search Google Shopping. Google Shopping search results (sponsored included), to find the product ID of a product. Free, limited to 30 searches per hour.
    #
    # +GET /search+
    #
    # @param query [String] (required) Keywords
    # @param marketplace [String] Country whose Google Shopping results are read, in its currency, e.g. us (US): us (USD), gb (GBP), fr (EUR), de (EUR), es (EUR), it (EUR), nl (EUR), be (EUR), at (EUR), ch (CHF), ie (EUR), pt (EUR),…
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def search_google_shopping(request_options: nil, **params)
      call_operation("search_google_shopping", params, request_options)
    end

    # Also track a product in other countries. Tracks the same product in other countries, each one a product of your watchlist (its own checks and credits, within your plan's product limit: all of them fit, or none is added), searched there with the product's title, with its drop aler…
    #
    # +POST /products/{id}/compare+
    #
    # @param id [String] (required) product_id of any of the compared products
    # @param regions [Array<String>] (required) Countries (marketplace ids) to also track the product in
    # @param currency [String] Currency the prices are converted into; the comparison keeps the last one chosen (EUR or USD at first, after the account's language)
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def track_in_regions(request_options: nil, **params)
      call_operation("track_in_regions", params, request_options)
    end

    # Track a product. Adds a product ID or a Google Shopping link to your watchlist. A product ID alone works only for a product PriceBell already knows in that country (a search result, or one added by its link before): otherwise send its Google Shopping link.…
    #
    # +POST /products+
    #
    # @param product [String] (required) product ID (6883422599141817139) or Google Shopping product link. A product ID alone works only for a product PriceBell already knows in that country (a search result, or one added by its link before…
    # @param marketplace [String] Country whose Google Shopping results are read, in its currency, e.g. us (US): us (USD), gb (GBP), fr (EUR), de (EUR), es (EUR), it (EUR), nl (EUR), be (EUR), at (EUR), ch (CHF), ie (EUR), pt (EUR),…
    # @param target_price [Numeric] Email the owner when the price goes at or below this amount (on the free plan, for the first 5 products with an alert). null removes it.
    # @param interval_minutes [Integer] Minutes between two checks (1440 = daily). Checks faster than daily need a plan or a credit pack: every 60 minutes with a pack or Starter, 30 with Pro, 30 with Business, 5 with Scale, 5 with Volume,…
    # @param wait [Boolean] Answer once the first check is done (up to 45 seconds)
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def track_product(request_options: nil, **params)
      call_operation("track_product", params, request_options)
    end

    # Set the comparison's currency and alert. The currency prices are converted into, and the "cheaper in another country" alert: an email (and chat channels) when another country's converted price is at least alert_percent below home's, once when it gets there, then again only after…
    #
    # +PATCH /products/{id}/compare+
    #
    # @param id [String] (required) product_id of any of the compared products
    # @param currency [String] Currency the prices are converted into; the comparison keeps the last one chosen (EUR or USD at first, after the account's language)
    # @param alert [Boolean] Turn the alert on or off
    # @param alert_percent [Integer] How much cheaper, in %, another country has to be
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def update_comparison(request_options: nil, **params)
      call_operation("update_comparison", params, request_options)
    end

    # Change alerts and checks. Target price, drop alerts, check interval, or pause. Send only what changes. On the free plan, alerts (price drop, offered again, target price) email for the first 5 products added among the active ones with an alert set; the others stay t…
    #
    # +PATCH /products/{id}+
    #
    # @param id [String] (required) product_id returned when the product was added
    # @param target_price [Numeric] Email the owner when the price goes at or below this amount (on the free plan, for the first 5 products with an alert). null removes it.
    # @param interval_minutes [Integer] Minutes between two checks (1440 = daily). Checks faster than daily need a plan or a credit pack: every 60 minutes with a pack or Starter, 30 with Pro, 30 with Business, 5 with Scale, 5 with Volume,…
    # @param alert_on_drop [Boolean] Email when the price drops or the product is offered again (on the free plan, for the first 5 products with an alert)
    # @param paused [Boolean] Stop checking (and charging) for now; false resumes, unless our team paused it (paused_by_team)
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def update_product(request_options: nil, **params)
      call_operation("update_product", params, request_options)
    end

    # Remove the target price. Sends exactly {"target_price": null}: update_product cannot, since nil values are omitted.
    #
    # +PATCH /products/{id}+
    #
    # @param id [String] (required) product_id returned when the product was added
    # @param request_options [Hash, nil] +:timeout+ (seconds), +:headers+, +:max_retries+
    # @return [JsonResponse] the same response as update_product
    def clear_target_price(id:, request_options: nil)
      call_operation("update_product", { "id" => id, "target_price" => Serialization::JSON_NULL }, request_options)
    end
  end
end
