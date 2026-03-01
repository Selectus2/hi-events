# frozen_string_literal: true

class EventSetting < ApplicationRecord
  belongs_to :event

  validates :price_display_mode, inclusion: { in: %w[INCLUSIVE EXCLUSIVE] }

  def default_payment_provider
    self[:default_payment_provider] || "STRIPE"
  end
end
