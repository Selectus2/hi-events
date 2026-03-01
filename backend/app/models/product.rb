# frozen_string_literal: true

class Product < ApplicationRecord
  acts_as_tenant :account, through: :event
  include Filterable

  TYPES = %w[PAID FREE DONATION TIERED].freeze

  belongs_to :event
  belongs_to :product_category, optional: true

  has_many :product_prices,      dependent: :destroy
  has_many :product_taxes_and_fees, dependent: :destroy
  has_many :taxes_and_fees, through: :product_taxes_and_fees
  has_many :product_questions, dependent: :destroy
  has_many :questions, through: :product_questions
  has_many :order_items, dependent: :destroy
  has_many :attendees,  dependent: :destroy

  validates :title, presence: true
  validates :type,  inclusion: { in: TYPES }

  scope :visible, -> { where(is_hidden: false) }
  scope :for_sale, -> {
    now = Time.current
    where("(sale_start_date IS NULL OR sale_start_date <= ?) AND (sale_end_date IS NULL OR sale_end_date >= ?)", now, now)
  }

  default_scope { order(position: :asc) }

  # Override STI — we use type as a data field, not Rails STI
  self.inheritance_column = :_type_disabled
end
