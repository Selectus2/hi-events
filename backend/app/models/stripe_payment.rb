# frozen_string_literal: true

class StripePayment < ApplicationRecord
  belongs_to :order

  validates :payment_intent_id, presence: true
end
