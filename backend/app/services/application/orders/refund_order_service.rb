# frozen_string_literal: true

class Application::Orders::RefundOrderService
  def self.call(**args) = new(**args).call

  def initialize(order:, amount: nil, reason: nil)
    @order  = order
    @amount = amount&.to_d || @order.total_gross
    @reason = reason
  end

  def call
    return { success: false, error: "Order is not paid" } unless @order.paid?

    result = Domain::Payment::StripePaymentService.new(@order).refund(amount: @amount, reason: @reason)
    return { success: false, error: result[:error] } unless result[:success]

    ActiveRecord::Base.transaction do
      @order.order_refunds.create!(
        amount: @amount, currency: @order.currency, status: "SUCCEEDED",
        payment_provider: "STRIPE", payment_provider_refund_id: result[:refund_id]
      )
      new_refunded = @order.total_refunded + @amount
      status = new_refunded >= @order.total_gross ? "REFUNDED" : "PARTIALLY_REFUNDED"
      @order.update!(total_refunded: new_refunded, refund_status: status)
      UpdateEventStatisticsJob.perform_later(@order.event_id)
    end
    { success: true }
  rescue ActiveRecord::RecordInvalid => e
    { success: false, error: e.message }
  end
end
