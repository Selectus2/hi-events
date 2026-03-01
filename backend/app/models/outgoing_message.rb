# frozen_string_literal: true

class OutgoingMessage < ApplicationRecord
  STATUSES = %w[PENDING SENT FAILED].freeze

  belongs_to :event,    optional: true
  belongs_to :order,    optional: true
  belongs_to :attendee, optional: true

  validates :status, inclusion: { in: STATUSES }

  # Override STI
  self.inheritance_column = :_type_disabled
end
