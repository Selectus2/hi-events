# frozen_string_literal: true

class AttendeeSerializer
  include JSONAPI::Serializer
  attributes :short_id, :public_id, :first_name, :last_name, :email, :status,
             :locale, :notes, :checked_in_at, :created_at
  attribute(:checked_in) { |a| a.checked_in? }
  belongs_to :product,       serializer: ProductSerializer
  belongs_to :product_price, serializer: ProductPriceSerializer
end
