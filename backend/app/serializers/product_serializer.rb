# frozen_string_literal: true

class ProductSerializer
  include JSONAPI::Serializer
  attributes :title, :description, :type, :position, :max_per_order, :min_per_order,
             :sale_start_date, :sale_end_date, :is_hidden, :start_collapsed,
             :hide_before_sale_start_date, :hide_after_sale_end_date,
             :hide_when_sold_out, :show_quantity_remaining,
             :is_hidden_without_promo_code, :sales_volume, :created_at
  has_many :product_prices, serializer: ProductPriceSerializer
  has_many :taxes_and_fees, serializer: TaxAndFeeSerializer
end
