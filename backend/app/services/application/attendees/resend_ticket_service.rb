# frozen_string_literal: true

module Application
  module Attendees
    class ResendTicketService
      def initialize(attendee)
        @attendee = attendee
      end

      def call
        SendAttendeeTicketJob.perform_later(@attendee.id)
      end
    end
  end
end
