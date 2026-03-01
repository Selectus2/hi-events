# frozen_string_literal: true

class Account < ApplicationRecord
  include ShortIdentifiable
  include HasImages

  has_many :account_users, dependent: :destroy
  has_many :users, through: :account_users
  has_many :events, dependent: :destroy
  has_many :organizers, dependent: :destroy
  has_many :taxes_and_fees, dependent: :destroy
  has_one  :account_configuration, dependent: :destroy

  validates :name,  presence: true
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :short_id, presence: true, uniqueness: true
  validates :currency_code, length: { is: 3 }

  before_create :assign_short_id

  private

  def assign_short_id
    self.short_id ||= ShortId.generate(size: 12)
  end
end
