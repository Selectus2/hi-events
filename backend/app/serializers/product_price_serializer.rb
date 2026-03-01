# frozen_string_literal: true

class ProductPriceSerializer
  include JSONAPI::Serializer
  attributes :price, :label, :sale_start_date, :sale_end_date,
             :initial_quantity_available, :quantity_sold, :is_hidden, :position
end
