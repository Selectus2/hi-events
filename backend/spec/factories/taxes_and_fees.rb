# frozen_string_literal: true

FactoryBot.define do
  factory :tax_and_fee do
    association :account
    name        { "#{Faker::Lorem.word.titleize} Tax" }
    rate        { 0.10 }
    type        { "TAX" }
    calculation_type { "PERCENTAGE" }
    is_active   { true }
    description { nil }
  end
end
