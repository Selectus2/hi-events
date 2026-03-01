# frozen_string_literal: true

class OrderItemSerializer
  include JSONAPI::Serializer
  attributes :item_name, :product_type, :quantity, :price, :price_before_discount,
             :total_before_additions, :total_tax, :total_gross, :total_service_fee,
             :taxes_and_fees_rollup
  belongs_to :product,       serializer: ProductSerializer
  belongs_to :product_price, serializer: ProductPriceSerializer
end
