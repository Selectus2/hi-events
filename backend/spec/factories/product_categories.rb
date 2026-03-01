# frozen_string_literal: true

FactoryBot.define do
  factory :product_category do
    association :event
    name        { Faker::Lorem.words(number: 2).join(" ").titleize }
    description { Faker::Lorem.sentence }
    is_hidden   { false }
    no_products_message { nil }
  end
end
