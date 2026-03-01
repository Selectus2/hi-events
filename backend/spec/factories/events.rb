# frozen_string_literal: true

FactoryBot.define do
  factory :event do
    association :account
    association :organizer
    association :user
    title       { Faker::Lorem.words(number: 3).join(" ").titleize }
    description { Faker::Lorem.paragraph }
    start_date  { 30.days.from_now }
    end_date    { 31.days.from_now }
    timezone    { "UTC" }
    currency    { "USD" }
    status      { "DRAFT" }
    short_id    { ShortId.generate }
    location_details { {} }

    trait :published do
      status { "LIVE" }
    end

    trait :past do
      start_date { 10.days.ago }
      end_date   { 9.days.ago }
    end
  end
end
