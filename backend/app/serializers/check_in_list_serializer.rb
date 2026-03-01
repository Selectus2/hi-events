# frozen_string_literal: true

class CheckInListSerializer
  include JSONAPI::Serializer
  attributes :name, :short_id, :product_ids, :expires_at_enabled, :expires_at,
             :allow_check_in_without_payment, :created_at
end
