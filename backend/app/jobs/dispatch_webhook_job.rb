# frozen_string_literal: true

class DispatchWebhookJob < ApplicationJob
  queue_as :webhooks

  def perform(event_type:, resource_id:, resource_type:)
    Domain::Webhooks::WebhookDispatchService.call(
      event_type: event_type, resource_id: resource_id, resource_type: resource_type
    )
  end
end
