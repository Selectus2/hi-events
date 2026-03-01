# frozen_string_literal: true

FactoryBot.define do
  factory :order do
    association :event
    first_name  { Faker::Name.first_name }
    last_name   { Faker::Name.last_name }
    email       { Faker::Internet.email }
    status      { "COMPLETED" }
    payment_status { "PAYMENT_RECEIVED" }
    currency    { "USD" }
    total_gross { 50.00 }
    total_before_additions { 45.00 }
    total_tax   { 5.00 }
    total_fee   { 0.00 }
    total_refunded { 0.00 }
    short_id    { ShortId.order_short_id }
    public_id   { ShortId.public_id }
    session_id  { SecureRandom.hex(16) }

    trait :reserved do
      status { "RESERVED" }
      payment_status { "AWAITING_PAYMENT" }
      reserved_until { 15.minutes.from_now }
    end

    trait :free do
      total_gross { 0 }
      total_before_additions { 0 }
      total_tax { 0 }
      payment_status { "NO_PAYMENT_REQUIRED" }
    end

    trait :cancelled do
      status { "CANCELLED" }
    end
  end
end
