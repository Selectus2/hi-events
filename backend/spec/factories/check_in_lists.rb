# frozen_string_literal: true

FactoryBot.define do
  factory :check_in_list do
    association :event
    name        { Faker::Lorem.words(number: 2).join(" ") }
    description { Faker::Lorem.sentence }
    expires_at  { nil }
    short_id    { ShortId.generate }
    is_expired  { false }
  end
end
