# frozen_string_literal: true

class QuestionAnswer < ApplicationRecord
  belongs_to :question
  belongs_to :order
  belongs_to :attendee, optional: true
  belongs_to :product,  optional: true
end
