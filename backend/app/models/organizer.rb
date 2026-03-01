# frozen_string_literal: true

class Organizer < ApplicationRecord
  acts_as_tenant :account
  include HasImages
  include Filterable

  belongs_to :account
  has_many   :events, dependent: :nullify

  validates :name,     presence: true
  validates :email,    presence: true
  validates :timezone, presence: true
end
