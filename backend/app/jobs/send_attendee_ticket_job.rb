# frozen_string_literal: true

class SendAttendeeTicketJob < ApplicationJob
  queue_as :mailers

  def perform(attendee_id)
    AttendeeMailer.ticket(Attendee.find(attendee_id)).deliver_now
  end
end
