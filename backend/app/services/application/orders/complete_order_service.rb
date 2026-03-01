# frozen_string_literal: true

class Application::Orders::CompleteOrderService
  def self.call(**args) = new(**args).call

  def initialize(order:, params:)
    @order  = order
    @params = params
  end

  def call
    contract = Contracts::CompleteOrderContract.new.call(@params.to_h.deep_symbolize_keys)
    return { success: false, errors: contract.errors.to_h } if contract.failure?

    ActiveRecord::Base.transaction do
      @order.update!(
        first_name: @params[:first_name],
        last_name:  @params[:last_name],
        email:      @params[:email],
        address:    @params[:address]
      )

      cap = Domain::Capacity::CapacityValidationService.new(@order).validate
      return { success: false, errors: cap[:errors] } unless cap[:valid]

      create_attendees_and_answers
      Domain::Orders::OrderTotalsCalculator.new(@order).recalculate!
      @order.update!(status: "COMPLETED")

      SendOrderConfirmationJob.perform_later(@order.id)
      UpdateEventStatisticsJob.perform_later(@order.event_id)
      DispatchWebhookJob.perform_later(event_type: "order.completed", resource_id: @order.id, resource_type: "Order")

      { success: true, order: @order }
    end
  rescue ActiveRecord::RecordInvalid => e
    { success: false, errors: e.record.errors.full_messages }
  end

  private

  def create_attendees_and_answers
    (@params[:attendees] || []).each do |ap|
      attendee = @order.attendees.create!(
        product_id:       ap[:product_id],
        product_price_id: ap[:product_price_id],
        event_id:         @order.event_id,
        first_name:       ap[:first_name] || "",
        last_name:        ap[:last_name]  || "",
        email:            ap[:email] || @order.email.to_s,
        status:           "ACTIVE",
        short_id:         ShortId.generate,
        public_id:        ShortId.public_id,
        locale:           ap[:locale] || "en"
      )
      (ap[:question_answers] || []).each do |qa|
        QuestionAnswer.create!(question_id: qa[:question_id], order_id: @order.id,
                               attendee_id: attendee.id, answer: qa[:answer])
      end
    end

    (@params[:question_answers] || []).each do |qa|
      QuestionAnswer.create!(question_id: qa[:question_id], order_id: @order.id, answer: qa[:answer])
    end
  end
end
