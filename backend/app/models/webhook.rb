# frozen_string_literal: true

class Webhook < ApplicationRecord
  acts_as_tenant :account, through: :event

  belongs_to :event
  has_many   :webhook_logs, dependent: :destroy

  validates :url, presence: true, format: { with: URI::DEFAULT_PARSER.make_regexp(%w[http https]) }

  scope :active, -> { where(is_active: true) }
end
