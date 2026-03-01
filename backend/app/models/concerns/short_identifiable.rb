# frozen_string_literal: true

module ShortIdentifiable
  extend ActiveSupport::Concern

  included do
    before_create :assign_short_id
  end

  private

  def assign_short_id
    self.short_id ||= ShortId.generate(size: 12)
  end
end
