# frozen_string_literal: true

FactoryBot.define do
  factory :promo_code do
    association :event
    code        { Faker::Alphanumeric.alphanumeric(number: 8).upcase }
    discount    { 10.0 }
    discount_type { "PERCENTAGE" }
    is_active   { true }
    expiry_date { 30.days.from_now }
    max_allowed_usages { nil }
  end
end
