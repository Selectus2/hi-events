# frozen_string_literal: true

FactoryBot.define do
  factory :organizer do
    association :account
    name        { Faker::Company.name }
    description { Faker::Lorem.paragraph }
    email       { Faker::Internet.email }
    website     { Faker::Internet.url }
  end
end
