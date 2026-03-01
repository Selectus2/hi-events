# frozen_string_literal: true

FactoryBot.define do
  factory :account_user do
    association :account
    association :user
    role        { "ADMIN" }
    status      { "ACTIVE" }
    is_account_owner { false }

    trait :admin do
      role { "ADMIN" }
    end

    trait :organizer do
      role { "ORGANIZER" }
    end

    trait :guest do
      role { "GUEST" }
    end

    trait :owner do
      is_account_owner { true }
      role { "ADMIN" }
    end
  end
end
