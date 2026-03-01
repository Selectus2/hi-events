# frozen_string_literal: true

FactoryBot.define do
  factory :event_setting do
    association :event
    pre_checkout_message    { nil }
    post_checkout_message   { nil }
    order_timeout_in_minutes { 15 }
    homepage_body_background_color { "#ffffff" }
    homepage_primary_color  { "#7b68ee" }
    homepage_primary_text_color { "#ffffff" }
    homepage_secondary_color { "#f0f0f0" }
    homepage_secondary_text_color { "#333333" }
    homepage_background_color { "#f8f8f8" }
    allow_search_engine_indexing { true }
    price_display_mode      { "INCLUSIVE" }
  end
end
