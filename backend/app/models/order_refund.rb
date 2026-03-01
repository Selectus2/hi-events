# frozen_string_literal: true

class OrderRefund < ApplicationRecord
  STATUSES = %w[PENDING SUCCEEDED FAILED].freeze

  belongs_to :order

  validates :amount,   presence: true, numericality: { greater_than: 0 }
  validates :currency, presence: true
  validates :status,   inclusion: { in: STATUSES }
end
