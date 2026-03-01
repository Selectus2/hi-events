# frozen_string_literal: true

module Domain
  module Payment
    class StripeWebhookHandlerService
      def initialize(payload:, sig_header:)
        @payload    = payload
        @sig_header = sig_header
      end

      def handle
        event = construct_event!

        case event["type"]
        when "payment_intent.succeeded"
          handle_payment_succeeded(event["data"]["object"])
        when "payment_intent.payment_failed"
          handle_payment_failed(event["data"]["object"])
        when "charge.refunded"
          handle_charge_refunded(event["data"]["object"])
        else
          Rails.logger.info "[StripeWebhook] Unhandled event type: #{event['type']}"
        end
      end

      private

      def construct_event!
        Stripe::Webhook.construct_event(
          @payload,
          @sig_header,
          ENV.fetch("STRIPE_WEBHOOK_SECRET")
        )
      rescue Stripe::SignatureVerificationError => e
        raise "Invalid Stripe signature: #{e.message}"
      end

      def handle_payment_succeeded(intent)
        payment = StripePayment.find_by(payment_intent_id: intent["id"])
        return unless payment

        order = payment.order
        return unless order

        order.update!(
          payment_status: "PAYMENT_RECEIVED",
          status:         "COMPLETED"
        )

        SendOrderConfirmationJob.perform_later(order.id)
        UpdateEventStatisticsJob.perform_later(order.event_id)
        DispatchWebhookJob.perform_later(event_id: order.event_id, event_type: "order.payment_received", resource_id: order.id)
      end

      def handle_payment_failed(intent)
        payment = StripePayment.find_by(payment_intent_id: intent["id"])
        return unless payment

        payment.order&.update!(payment_status: "PAYMENT_FAILED")
      end

      def handle_charge_refunded(charge)
        payment = StripePayment.find_by(payment_intent_id: charge["payment_intent"])
        return unless payment

        order = payment.order
        return unless order

        refunded_amount = charge["amount_refunded"].to_f / 100
        order.update!(
          total_refunded: refunded_amount,
          payment_status: charge["refunded"] ? "REFUNDED" : "PARTIALLY_REFUNDED"
        )
      end
    end
  end
end
