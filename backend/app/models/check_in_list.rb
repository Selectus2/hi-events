# frozen_string_literal: true

class CheckInList < ApplicationRecord
  acts_as_tenant :account, through: :event
  include ShortIdentifiable

  belongs_to :event
  has_many   :attendee_check_ins, dependent: :destroy

  validates :name,     presence: true
  validates :short_id, presence: true, uniqueness: true

  def products
    return Product.where(event_id: event_id) if product_ids.blank?
    Product.where(id: product_ids)
  end
end
