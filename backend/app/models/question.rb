# frozen_string_literal: true

class Question < ApplicationRecord
  acts_as_tenant :account, through: :event

  BELONGS_TO_OPTIONS = %w[ORDER ATTENDEE].freeze
  TYPES = %w[TEXT CHECKBOX RADIO DROPDOWN MULTI_SELECT FILE DATE].freeze

  belongs_to :event
  has_many   :product_questions, dependent: :destroy
  has_many   :products, through: :product_questions
  has_many   :question_answers, dependent: :destroy

  validates :title,      presence: true
  validates :belongs_to, inclusion: { in: BELONGS_TO_OPTIONS }

  default_scope { order(position: :asc) }

  # Override STI
  self.inheritance_column = :_type_disabled
end
