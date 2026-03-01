# frozen_string_literal: true

class SendOrderConfirmationJob < ApplicationJob
  queue_as :mailers

  def perform(order_id)
    order = Order.find(order_id)
    OrderMailer.confirmation(order).deliver_now
    order.attendees.active.each { |a| AttendeeMailer.ticket(a).deliver_now }
  end
end
