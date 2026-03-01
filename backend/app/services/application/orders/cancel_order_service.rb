# frozen_string_literal: true

class Application::Orders::CancelOrderService
  def self.call(**args) = new(**args).call

  def initialize(order:)
    @order = order
  end

  def call
    return { success: false, error: "Cannot cancel order in state: #{@order.status}" } unless cancellable?
    ActiveRecord::Base.transaction do
      @order.update!(status: "CANCELLED")
      @order.attendees.update_all(status: "CANCELLED")
      DispatchWebhookJob.perform_later(event_type: "order.cancelled", resource_id: @order.id, resource_type: "Order")
    end
    { success: true }
  rescue ActiveRecord::RecordInvalid => e
    { success: false, error: e.message }
  end

  private

  def cancellable? = %w[RESERVED COMPLETED].include?(@order.status)
end
