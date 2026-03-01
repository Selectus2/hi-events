# frozen_string_literal: true

class Event < ApplicationRecord
  acts_as_tenant :account
  include ShortIdentifiable
  include HasImages
  include Filterable

  STATUSES = %w[DRAFT LIVE PAUSED ENDED CANCELLED ARCHIVED].freeze

  belongs_to :account
  belongs_to :user
  belongs_to :organizer, optional: true

  has_one  :event_setting,           dependent: :destroy
  has_one  :event_statistic,         dependent: :destroy
  has_many :event_daily_statistics,  dependent: :destroy
  has_many :products,                dependent: :destroy
  has_many :product_categories,      dependent: :destroy
  has_many :orders,                  dependent: :destroy
  has_many :attendees,               dependent: :destroy
  has_many :questions,               dependent: :destroy
  has_many :promo_codes,             dependent: :destroy
  has_many :check_in_lists,          dependent: :destroy
  has_many :capacity_assignments,    dependent: :destroy
  has_many :webhooks,                dependent: :destroy
  has_many :messages,                dependent: :destroy
  has_many :images,                  as: :entity, dependent: :destroy
  has_many :affiliates,              dependent: :destroy

  validates :title,    presence: true
  validates :currency, length: { is: 3 }
  validates :status,   inclusion: { in: STATUSES }, allow_nil: true
  validates :short_id, presence: true, uniqueness: true

  after_create :create_event_setting_and_statistic

  scope :live,      -> { where(status: "LIVE") }
  scope :upcoming,  -> { where("start_date > ?", Time.current) }

  private

  def create_event_setting_and_statistic
    create_event_setting! unless event_setting
    create_event_statistic!(
      unique_views: 0, total_views: 0, products_sold: 0,
      orders_created: 0, sales_total_gross: 0
    ) unless event_statistic
  end
end
