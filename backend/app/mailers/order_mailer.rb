# frozen_string_literal: true

class OrderMailer < ApplicationMailer
  def confirmation(order)
    @order = order
    @event = order.event
    mail(to: order.email, subject: "Your order confirmation — #{@event.title}")
  end

  def cancellation(order)
    @order = order
    @event = order.event
    mail(to: order.email, subject: "Your order has been cancelled — #{@event.title}")
  end

  def message(order, subject:, body:)
    @order = order
    @body  = body
    mail(to: order.email, subject: subject)
  end
end
