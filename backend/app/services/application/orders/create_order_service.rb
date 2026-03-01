# frozen_string_literal: true

class Application::Orders::CreateOrderService
  def self.call(**args) = new(**args).call

  def initialize(event:, session_id:, params:)
    @event      = event
    @session_id = session_id
    @params     = params
  end

  def call
    ActiveRecord::Base.transaction do
      @event.orders.reserved.for_session(@session_id).find_each(&:discard)

      timeout = @event.event_setting&.order_timeout_in_minutes || 15
      order = @event.orders.create!(
        session_id:     @session_id,
        status:         "RESERVED",
        payment_status: "AWAITING_PAYMENT",
        currency:       @event.currency,
        short_id:       ShortId.order_short_id,
        public_id:      ShortId.public_id,
        reserved_until: Time.current + timeout.minutes
      )
      { success: true, order: order }
    end
  rescue ActiveRecord::RecordInvalid => e
    { success: false, errors: e.record.errors.full_messages }
  end
end
