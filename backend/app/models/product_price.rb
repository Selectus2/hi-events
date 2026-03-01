# frozen_string_literal: true

class ProductPrice < ApplicationRecord
  belongs_to :product

  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }

  scope :available, -> {
    now = Time.current
    where("(sale_start_date IS NULL OR sale_start_date <= ?) AND (sale_end_date IS NULL OR sale_end_date >= ?)", now, now)
      .where(is_hidden: [false, nil])
  }

  default_scope { order(position: :asc) }
end
