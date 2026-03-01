# frozen_string_literal: true

class AccountConfiguration < ApplicationRecord
  acts_as_tenant :account

  belongs_to :account
  validates :key, presence: true, uniqueness: { scope: :account_id }
end
