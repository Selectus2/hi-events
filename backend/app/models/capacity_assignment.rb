# frozen_string_literal: true

class CapacityAssignment < ApplicationRecord
  acts_as_tenant :account, through: :event

  STATUSES    = %w[ACTIVE INACTIVE].freeze
  APPLIES_TOS = %w[PRODUCTS EVENT].freeze

  belongs_to :event

  validates :name,       presence: true
  validates :capacity,   presence: true, numericality: { greater_than: 0 }
  validates :status,     inclusion: { in: STATUSES }
  validates :applies_to, inclusion: { in: APPLIES_TOS }

  def available_capacity
    [capacity - used_capacity, 0].max
  end

  def sold_out?
    used_capacity >= capacity
  end
end
