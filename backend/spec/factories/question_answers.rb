# frozen_string_literal: true

FactoryBot.define do
  factory :question_answer do
    association :question
    association :order
    answer      { { "value" => Faker::Lorem.sentence } }
  end
end
