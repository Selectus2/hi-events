# frozen_string_literal: true

class ProductQuestion < ApplicationRecord
  belongs_to :product
  belongs_to :question
end
