# frozen_string_literal: true

FactoryBot.define do
  factory :question do
    association :event
    title       { Faker::Lorem.sentence(word_count: 5) }
    type        { "SHORT_TEXT" }
    required    { false }
    is_hidden   { false }
    belongs_to  { "ORDER" }
    options     { [] }
    position    { 1 }

    trait :select do
      type    { "MULTI_CHOICE_SINGLE_OPTION" }
      options { [{ "title" => "Option 1" }, { "title" => "Option 2" }] }
    end
  end
end
