# frozen_string_literal: true

FactoryBot.define do
  factory :user do
    first_name { Faker::Name.first_name }
    last_name  { Faker::Name.last_name }
    email      { Faker::Internet.unique.email }
    password   { "Password1!" }
    password_confirmation { "Password1!" }
    timezone   { "UTC" }
    locale     { "en" }
    status     { "ACTIVE" }
  end
end
