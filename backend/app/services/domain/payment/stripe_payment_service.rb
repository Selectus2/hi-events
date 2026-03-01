# frozen_string_literal: true

class Domain::Payment::StripePaymentService
  def initialize(order)
    @order = order
    @event = order.event
  end

  def create_payment_intent
    intent_params = {
      amount:   (@order.total_gross * 100).to_i,
      currency: @order.currency.downcase,
      metadata: { order_id: @order.id, event_id: @event.id }
    }
    account = @event.account
    if account.stripe_account_id.present? && account.stripe_connect_setup_complete
      intent_params[:transfer_data] = { destination: account.stripe_account_id }
      intent_params[:on_behalf_of]  = account.stripe_account_id
    end
    intent = Stripe::PaymentIntent.create(intent_params)
    @order.stripe_payments.create!(payment_intent_id: intent.id)
    { success: true, client_secret: intent.client_secret, payment_intent_id: intent.id }
  rescue Stripe::StripeError => e
    { success: false, error: e.message }
  end

  def refund(amount:, reason: nil)
    payment = @order.stripe_payments.last
    return { success: false, error: "No Stripe payment found" } unless payment

    params = { payment_intent: payment.payment_intent_id, amount: (amount * 100).to_i }
    params[:reason] = reason if reason.present?
    refund = Stripe::Refund.create(params)
    { success: true, refund_id: refund.id }
  rescue Stripe::StripeError => e
    { success: false, error: e.message }
  end
end
