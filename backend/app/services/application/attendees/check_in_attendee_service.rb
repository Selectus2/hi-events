# frozen_string_literal: true

module Application
  module Attendees
    class CheckInAttendeeService
      def self.call(**args) = new(**args).call

      def initialize(attendee:, check_in_list: nil, check_in_list_id: nil, user: nil)
        @attendee      = attendee
        @check_in_list = check_in_list || (check_in_list_id ? CheckInList.find_by(id: check_in_list_id) : nil)
      end

      def call
        return { success: false, error: "Attendee already checked in" } if already_checked_in?

        check_in = AttendeeCheckIn.create!(
          attendee:       @attendee,
          check_in_list:  @check_in_list,
          checked_in_at:  Time.current
        )
        { success: true, check_in: check_in }
      rescue ActiveRecord::RecordInvalid => e
        { success: false, error: e.record.errors.full_messages.join(", ") }
      end

      private

      def already_checked_in?
        scope = AttendeeCheckIn.where(attendee: @attendee)
        scope = scope.where(check_in_list: @check_in_list) if @check_in_list
        scope.exists?
      end
    end
  end
end
