# frozen_string_literal: true

class EventMessageMailer < ApplicationMailer
  def send_message(message:, recipient:)
    @message   = message
    @recipient = recipient
    @event     = message.event
    mail(to: recipient.email, subject: message.subject)
  end
end
