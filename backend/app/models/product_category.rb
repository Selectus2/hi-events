# frozen_string_literal: true

class ProductCategory < ApplicationRecord
  acts_as_tenant :account, through: :event

  belongs_to :event
  has_many   :products, dependent: :nullify

  validates :name, presence: true

  scope :visible, -> { where(is_hidden: false) }
  default_scope { order(position: :asc) }
end
