# frozen_string_literal: true

# Generated from the PriceBell OpenAPI document. Do not edit by hand.

module PriceBell
  # Path, methods, response kind and parameter names of every documented operation.
  ENDPOINTS = {
    "check_product" => {
      path: "/products/{id}/check",
      methods: ["POST"].freeze,
      response: :json,
      required: ["id"].freeze,
      params: ["id", "wait"].freeze
    }.freeze,
    "compare_regions" => {
      path: "/products/{id}/compare",
      methods: ["GET"].freeze,
      response: :json,
      required: ["id"].freeze,
      params: ["id", "currency"].freeze
    }.freeze,
    "delete_product" => {
      path: "/products/{id}",
      methods: ["DELETE"].freeze,
      response: :json,
      required: ["id"].freeze,
      params: ["id"].freeze
    }.freeze,
    "get_account" => {
      path: "/account",
      methods: ["GET"].freeze,
      response: :json,
      required: [].freeze,
      params: [].freeze
    }.freeze,
    "get_google_product_history" => {
      path: "/history",
      methods: ["GET"].freeze,
      response: :json,
      required: ["google_product_id"].freeze,
      params: ["google_product_id", "marketplace", "days"].freeze
    }.freeze,
    "get_product" => {
      path: "/products/{id}",
      methods: ["GET"].freeze,
      response: :json,
      required: ["id"].freeze,
      params: ["id", "days"].freeze
    }.freeze,
    "get_sellers" => {
      path: "/products/{id}/sellers",
      methods: ["GET"].freeze,
      response: :json,
      required: ["id"].freeze,
      params: ["id"].freeze
    }.freeze,
    "leave_comparison" => {
      path: "/products/{id}/compare",
      methods: ["DELETE"].freeze,
      response: :json,
      required: ["id"].freeze,
      params: ["id"].freeze
    }.freeze,
    "list_products" => {
      path: "/products",
      methods: ["GET"].freeze,
      response: :json,
      required: [].freeze,
      params: ["google_product_id", "marketplace", "filter", "page", "limit"].freeze
    }.freeze,
    "search_google_shopping" => {
      path: "/search",
      methods: ["GET"].freeze,
      response: :json,
      required: ["query"].freeze,
      params: ["query", "marketplace"].freeze
    }.freeze,
    "track_in_regions" => {
      path: "/products/{id}/compare",
      methods: ["POST"].freeze,
      response: :json,
      required: ["id", "regions"].freeze,
      params: ["id", "regions", "currency"].freeze
    }.freeze,
    "track_product" => {
      path: "/products",
      methods: ["POST"].freeze,
      response: :json,
      required: ["product"].freeze,
      params: ["product", "marketplace", "target_price", "interval_minutes", "wait"].freeze
    }.freeze,
    "update_comparison" => {
      path: "/products/{id}/compare",
      methods: ["PATCH"].freeze,
      response: :json,
      required: ["id"].freeze,
      params: ["id", "currency", "alert", "alert_percent"].freeze
    }.freeze,
    "update_product" => {
      path: "/products/{id}",
      methods: ["PATCH"].freeze,
      response: :json,
      required: ["id"].freeze,
      params: ["id", "target_price", "interval_minutes", "alert_on_drop", "paused"].freeze
    }.freeze
  }.freeze
end
