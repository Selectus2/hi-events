# frozen_string_literal: true

class User < ApplicationRecord
  # Devise modules
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :confirmable, :jwt_authenticatable,
         jwt_revocation_strategy: self

  # JWT revocation via JTI column
  include Devise::JWT::RevocationStrategies::JTIMatcher

  has_many :account_users, dependent: :destroy
  has_many :accounts, through: :account_users
  has_many :sent_messages, class_name: "Message", foreign_key: :sent_by_user_id, dependent: :nullify

  validates :first_name, presence: true
  validates :timezone,   presence: true

  def full_name
    [first_name, last_name].compact.join(" ")
  end

  def jwt_payload
    { "account_id" => primary_account_id }
  end

  private

  def primary_account_id
    account_users.where(is_account_owner: true).first&.account_id ||
      account_users.first&.account_id
  end
end
