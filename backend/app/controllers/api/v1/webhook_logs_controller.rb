# frozen_string_literal: true

class Api::V1::WebhookLogsController < Api::V1::BaseController
  def index
    event   = Event.find(params[:event_id])
    webhook = event.webhooks.find(params[:webhook_id])
    authorize! :read, Webhook
    logs    = webhook.webhook_logs.order(created_at: :desc)
    paginated_response(logs)
  end
end
