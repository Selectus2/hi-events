# frozen_string_literal: true

class Attendee < ApplicationRecord
  acts_as_tenant :account, through: :event
  include Filterable

  STATUSES = %w[ACTIVE CANCELLED].freeze

  belongs_to :order
  belongs_to :product
  belongs_to :product_price
  belongs_to :event
  belongs_to :checked_in_by_user, class_name: "User", foreign_key: :checked_in_by, optional: true
  belongs_to :checked_out_by_user, class_name: "User", foreign_key: :checked_out_by, optional: true

  has_many :attendee_check_ins, dependent: :destroy
  has_many :question_answers,   dependent: :destroy
  has_many :outgoing_messages,  dependent: :destroy

  validates :email,     presence: true
  validates :status,    inclusion: { in: STATUSES }
  validates :short_id,  presence: true
  validates :public_id, presence: true, uniqueness: true

  before_create :assign_ids

  scope :active, -> { where(status: "ACTIVE") }

  def checked_in?
    attendee_check_ins.exists?
  end

  private

  def assign_ids
    self.short_id  ||= ShortId.generate(size: 12)
    self.public_id ||= ShortId.public_id
  end
end
