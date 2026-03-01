# frozen_string_literal: true

FactoryBot.define do
  factory :attendee do
    association :event
    association :order
    association :product
    association :product_price
    first_name  { Faker::Name.first_name }
    last_name   { Faker::Name.last_name }
    email       { Faker::Internet.email }
    status      { "ACTIVE" }
    short_id    { ShortId.generate }
    public_id   { ShortId.public_id }
    locale      { "en" }

    trait :checked_in do
      after(:create) do |attendee|
        create(:attendee_check_in, attendee: attendee)
      end
    end
  end
end
