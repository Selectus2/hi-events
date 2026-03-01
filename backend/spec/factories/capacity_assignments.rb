# frozen_string_literal: true

FactoryBot.define do
  factory :capacity_assignment do
    association :event
    name        { Faker::Lorem.words(number: 2).join(" ") }
    capacity    { 100 }
    used_capacity { 0 }
    status      { "ACTIVE" }
  end
end
