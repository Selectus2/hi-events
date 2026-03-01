# frozen_string_literal: true

class WebhookLogSerializer
  include JSONAPI::Serializer
  attributes :event_type, :response_status, :request_body, :response_body,
             :was_successful, :attempt_number, :created_at
end
