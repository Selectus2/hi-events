# frozen_string_literal: true

class Order < ApplicationRecord
  acts_as_tenant :account, through: :event
  include ShortIdentifiable
  include Filterable

  STATUSES        = %w[RESERVED COMPLETED CANCELLED].freeze
  PAYMENT_STATUSES = %w[AWAITING_PAYMENT PAYMENT_RECEIVED PAID NO_PAYMENT_REQUIRED
                        PARTIALLY_REFUNDED REFUNDED PAYMENT_FAILED AWAITING_OFFLINE_PAYMENT].freeze
  REFUND_STATUSES  = %w[NONE PARTIAL FULL].freeze

  belongs_to :event
  belongs_to :promo_code, optional: true

  has_many :order_items,            dependent: :destroy
  has_many :attendees,              dependent: :destroy
  has_many :question_answers,       dependent: :destroy
  has_many :stripe_payments,        dependent: :destroy
  has_many :order_refunds,          dependent: :destroy
  has_one  :order_application_fee,  dependent: :destroy
  has_one  :invoice,                dependent: :destroy
  has_many :messages,               dependent: :nullify
  has_many :outgoing_messages,      dependent: :destroy

  validates :short_id,      presence: true
  validates :public_id,     presence: true, uniqueness: true
  validates :status,        inclusion: { in: STATUSES }
  validates :currency,      presence: true

  before_create :assign_ids

  scope :completed,         -> { where(status: "COMPLETED") }
  scope :reserved,          -> { where(status: "RESERVED") }
  scope :for_session,       ->(session_id) { where(session_id: session_id) }
  scope :expired_reserved,  -> { where(status: "RESERVED").where("reserved_until < ?", Time.current) }

  def reserved?
    status == "RESERVED"
  end

  def completed?
    status == "COMPLETED"
  end

  def paid?
    payment_status == "PAID"
  end

  private

  def assign_ids
    self.short_id  ||= ShortId.order_short_id
    self.public_id ||= ShortId.public_id
  end
end
