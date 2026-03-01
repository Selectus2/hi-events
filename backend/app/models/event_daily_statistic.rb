# frozen_string_literal: true

class EventDailyStatistic < ApplicationRecord
  belongs_to :event

  validates :date, presence: true, uniqueness: { scope: :event_id }
end
