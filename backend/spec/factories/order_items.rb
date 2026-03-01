# frozen_string_literal: true

FactoryBot.define do
  factory :order_item do
    association :order
    association :product
    association :product_price
    quantity    { 1 }
    unit_price  { 50.00 }
    total_before_additions { 50.00 }
    total_tax   { 0.00 }
    total_fee   { 0.00 }
    total_gross { 50.00 }
    price_before_discount { 50.00 }
  end
end
