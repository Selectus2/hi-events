# frozen_string_literal: true

class Image < ApplicationRecord
  TYPES = %w[COVER LOGO BACKGROUND GALLERY].freeze

  belongs_to :entity, polymorphic: true, optional: true

  validates :image_type, inclusion: { in: TYPES }, allow_nil: true

  # Override STI
  self.inheritance_column = :_type_disabled
end
