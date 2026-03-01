# frozen_string_literal: true

class AttendeeMailer < ApplicationMailer
  def ticket(attendee)
    @attendee = attendee
    @event    = attendee.event

    pdf = Domain::Pdf::TicketPdfGenerator.new(attendee).generate
    attachments["ticket-#{attendee.short_id}.pdf"] = {
      mime_type: "application/pdf",
      content:   pdf
    }

    mail(to: attendee.email, subject: "Your ticket for #{@event.title}")
  end
end
