# frozen_string_literal: true

class Message < ApplicationRecord
  acts_as_tenant :account, through: :event

  TYPES    = %w[ATTENDEE ORDER EVENT].freeze
  STATUSES = %w[PENDING SENT FAILED].freeze

  belongs_to :event
  belongs_to :order,        optional: true
  belongs_to :sent_by_user, class_name: "User", foreign_key: :sent_by_user_id

  validates :subject, presence: true
  validates :message, presence: true
  validates :status,  inclusion: { in: STATUSES }

  # Override STI
  self.inheritance_column = :_type_disabled
end
