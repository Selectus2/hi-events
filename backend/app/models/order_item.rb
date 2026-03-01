# frozen_string_literal: true

class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :product
  belongs_to :product_price

  validates :quantity, presence: true, numericality: { greater_than: 0 }
  validates :price,    presence: true

  # Override STI
  self.inheritance_column = :_type_disabled
end
