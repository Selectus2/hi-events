# frozen_string_literal: true

FactoryBot.define do
  factory :product_price do
    association :product
    price       { 50.00 }
    label       { nil }
    is_default  { true }
    sale_start_date { nil }
    sale_end_date   { nil }
  end
end
