# frozen_string_literal: true

module HasImages
  extend ActiveSupport::Concern

  included do
    has_many :images, as: :entity, dependent: :destroy
  end

  def cover_image
    images.find_by(type: "COVER")
  end

  def logo_image
    images.find_by(type: "LOGO")
  end
end
