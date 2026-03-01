# frozen_string_literal: true

class Affiliate < ApplicationRecord
  belongs_to :event, optional: true

  validates :code, presence: true, uniqueness: true
end
