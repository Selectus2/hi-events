# frozen_string_literal: true

FactoryBot.define do
  factory :product do
    association :event
    title       { Faker::Commerce.product_name }
    description { Faker::Lorem.sentence }
    type        { "TICKET" }
    price       { Faker::Commerce.price(range: 10..200) }
    quantity_available { 100 }
    sale_start_date { 1.day.ago }
    sale_end_date   { 30.days.from_now }
    status      { "ACTIVE" }
    position    { 1 }
    is_hidden   { false }
    hide_before_sale_start_date { false }
    hide_after_sale_end_date { false }
    hide_when_sold_out { false }
    show_quantity_remaining { false }
    is_before_sale_start_date_shown { true }

    trait :hidden do
      is_hidden { true }
    end

    trait :free do
      price { 0 }
      type  { "TICKET" }
    end

    trait :donation do
      type { "DONATION" }
    end
  end
end
