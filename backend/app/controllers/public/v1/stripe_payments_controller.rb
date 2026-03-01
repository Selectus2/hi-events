# frozen_string_literal: true

class Public::V1::StripePaymentsController < Public::V1::BaseController
  before_action :set_event_and_order

  def create
    result = Domain::Payment::StripePaymentService.new(@order).create_payment_intent
    if result[:success]
      render json: { data: { client_secret: result[:client_secret], payment_intent_id: result[:payment_intent_id] } }
    else
      render json: { error: result[:error] }, status: :unprocessable_entity
    end
  end

  def show
    payment = @order.stripe_payments.last
    if payment
      render json: { data: { payment_intent_id: payment.payment_intent_id } }
    else
      render json: { error: "No payment found" }, status: :not_found
    end
  end

  private

  def set_event_and_order
    event  = Event.unscoped.kept.find_by!(short_id: params[:event_id])
    ActsAsTenant.current_tenant = event.account
    @order = event.orders.find_by!(short_id: params[:short_id])
  end
end
