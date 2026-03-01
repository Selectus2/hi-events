# frozen_string_literal: true

class WebhookSerializer
  include JSONAPI::Serializer
  attributes :url, :event_types, :is_active, :created_at
end
