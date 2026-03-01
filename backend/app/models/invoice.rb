# frozen_string_literal: true

class Invoice < ApplicationRecord
  belongs_to :order
  belongs_to :event

  STATUSES = %w[DRAFT ISSUED PAID CANCELLED].freeze
  validates :status, inclusion: { in: STATUSES }
end
