# frozen_string_literal: true

FactoryBot.define do
  factory :account do
    name        { Faker::Company.name }
    email       { Faker::Internet.unique.email }
    currency_code { "USD" }
    timezone    { "UTC" }
    short_id    { ShortId.generate }
  end
end
