# frozen_string_literal: true

require "csv"

module Exporters
  class AttendeesCsvExporter
    HEADERS = %w[id short_id public_id first_name last_name email status product
                 product_price order_short_id checked_in_at locale created_at].freeze

    def initialize(event)
      @event = event
    end

    def export
      attendees = @event.attendees.includes(:product, :product_price, :order).order(:created_at)
      CSV.generate(headers: true) do |csv|
        csv << HEADERS
        attendees.each do |a|
          csv << [a.id, a.short_id, a.public_id, a.first_name, a.last_name, a.email,
                  a.status, a.product&.title, a.product_price&.label || a.product_price&.price,
                  a.order&.short_id, a.checked_in_at, a.locale, a.created_at]
        end
      end
    end
  end
end
