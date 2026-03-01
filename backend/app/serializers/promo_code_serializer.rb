# frozen_string_literal: true

class PromoCodeSerializer
  include JSONAPI::Serializer
  attributes :code, :discount, :discount_type, :expiry_date,
             :attendee_usage_count, :order_usage_count, :max_allowed_usages,
             :applicable_product_ids
end
