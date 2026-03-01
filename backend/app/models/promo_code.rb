# frozen_string_literal: true

class PromoCode < ApplicationRecord
  acts_as_tenant :account, through: :event
  include Filterable

  DISCOUNT_TYPES = %w[PERCENTAGE FIXED].freeze

  belongs_to :event
  has_many   :orders, dependent: :nullify

  validates :code, presence: true, uniqueness: { scope: :event_id }
  validates :discount_type, inclusion: { in: DISCOUNT_TYPES }, allow_nil: true
  validates :discount, numericality: { greater_than_or_equal_to: 0 }

  scope :active, -> {
    where("expiry_date IS NULL OR expiry_date > ?", Time.current)
      .where("max_allowed_usages IS NULL OR order_usage_count < max_allowed_usages")
  }

  def expired?
    expiry_date.present? && expiry_date <= Time.current
  end

  def usage_limit_reached?
    max_allowed_usages.present? && order_usage_count >= max_allowed_usages
  end
end
