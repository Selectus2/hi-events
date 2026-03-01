# frozen_string_literal: true

FactoryBot.define do
  factory :attendee_check_in do
    association :attendee
    checked_in_at { Time.current }
    check_in_list { nil }
  end
end
