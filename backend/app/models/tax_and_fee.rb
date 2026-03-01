# frozen_string_literal: true

class TaxAndFee < ApplicationRecord
  acts_as_tenant :account

  CALCULATION_TYPES = %w[FIXED PERCENTAGE].freeze
  TYPES             = %w[TAX FEE].freeze

  belongs_to :account
  has_many   :product_taxes_and_fees, dependent: :destroy
  has_many   :products, through: :product_taxes_and_fees

  validates :name,             presence: true
  validates :calculation_type, inclusion: { in: CALCULATION_TYPES }
  validates :rate,             presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :type,             inclusion: { in: TYPES }

  scope :active,   -> { where(is_active: true) }
  scope :defaults, -> { where(is_default: true) }
  scope :taxes,    -> { where(type: "TAX") }
  scope :fees,     -> { where(type: "FEE") }
end
