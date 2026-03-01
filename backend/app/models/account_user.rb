# frozen_string_literal: true

class AccountUser < ApplicationRecord
  acts_as_tenant :account

  belongs_to :account
  belongs_to :user
  belongs_to :invited_by, class_name: "User", foreign_key: :invited_by_user_id, optional: true

  ROLES    = %w[ADMIN ORGANIZER GUEST].freeze
  STATUSES = %w[INVITED ACTIVE SUSPENDED].freeze

  validates :role,   inclusion: { in: ROLES }
  validates :status, inclusion: { in: STATUSES }

  scope :active, -> { where(status: "ACTIVE") }
  scope :owners, -> { where(is_account_owner: true) }
end
