# frozen_string_literal: true

class AttendeeCheckIn < ApplicationRecord
  belongs_to :attendee
  belongs_to :check_in_list, optional: true
  belongs_to :event
  belongs_to :order, optional: true
  belongs_to :created_by, class_name: "User", foreign_key: :created_by_user_id, optional: true
end
