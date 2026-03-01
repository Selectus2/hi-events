# frozen_string_literal: true

class Public::V1::StripeWebhooksController < Public::V1::BaseController
  def receive
    payload    = request.body.read
    sig_header = request.env["HTTP_STRIPE_SIGNATURE"]

    begin
      event = Stripe::Webhook.construct_event(
        payload, sig_header, ENV.fetch("STRIPE_WEBHOOK_SECRET")
      )
    rescue JSON::ParserError
      return render json: { error: "Invalid payload" }, status: :bad_request
    rescue Stripe::SignatureVerificationError
      return render json: { error: "Invalid signature" }, status: :bad_request
    end

    Domain::Payment::StripeWebhookHandlerService.new(event).handle
    render json: { received: true }
  end
end
