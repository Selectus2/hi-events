# frozen_string_literal: true

class Application::Orders::MarkOrderAsPaidService
  def self.call(**args) = new(**args).call

  def initialize(order:, user:)
    @order = order
    @user  = user
  end

  def call
    ActiveRecord::Base.transaction do
      @order.update!(payment_status: "PAID", is_manually_created: true)
      SendOrderConfirmationJob.perform_later(@order.id)
      UpdateEventStatisticsJob.perform_later(@order.event_id)
    end
    { success: true }
  rescue ActiveRecord::RecordInvalid => e
    { success: false, error: e.message }
  end
end
