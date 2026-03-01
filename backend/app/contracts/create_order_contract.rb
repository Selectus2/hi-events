# frozen_string_literal: true

module Contracts
  class CreateOrderContract < Dry::Validation::Contract
    params do
      optional(:promo_code).maybe(:string)
      required(:order_items).array(:hash) do
        required(:product_id).filled(:integer)
        required(:product_price_id).filled(:integer)
        required(:quantity).filled(:integer, gt?: 0)
      end
    end
    rule(:order_items) { key.failure("must have at least one item") if value.empty? }
  end
end
