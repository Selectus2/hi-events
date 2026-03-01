# frozen_string_literal: true

class Api::V1::WebhooksController < Api::V1::BaseController
  before_action :set_event
  before_action :set_webhook, only: %i[show update destroy]

  def index
    authorize! :read, Webhook
    webhooks = @event.webhooks
    render json: { data: serialize(webhooks) }
  end

  def show
    authorize! :read, @webhook
    render json: { data: serialize(@webhook) }
  end

  def create
    authorize! :create, Webhook
    webhook = @event.webhooks.new(webhook_params)
    if webhook.save
      render json: { data: serialize(webhook) }, status: :created
    else
      render json: { errors: webhook.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    authorize! :update, @webhook
    if @webhook.update(webhook_params)
      render json: { data: serialize(@webhook) }
    else
      render json: { errors: @webhook.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    authorize! :destroy, @webhook
    @webhook.discard
    head :no_content
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end

  def set_webhook
    @webhook = @event.webhooks.find(params[:id] || params[:webhook_id])
  end

  def webhook_params
    params.require(:webhook).permit(:url, :is_active, :secret, event_types: [])
  end
end
