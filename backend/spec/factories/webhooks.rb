# frozen_string_literal: true

FactoryBot.define do
  factory :webhook do
    association :event
    endpoint    { Faker::Internet.url }
    event_types { ["order.created"] }
    is_active   { true }
  end
end
