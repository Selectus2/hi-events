# frozen_string_literal: true

require "csv"

module Exporters
  class OrdersCsvExporter
    HEADERS = %w[id short_id public_id first_name last_name email status
                 payment_status total_gross total_before_additions total_tax
                 total_fee currency promo_code created_at].freeze

    def initialize(event)
      @event = event
    end

    def export
      orders = @event.orders.completed.order(:created_at)
      CSV.generate(headers: true) do |csv|
        csv << HEADERS
        orders.each do |o|
          csv << [o.id, o.short_id, o.public_id, o.first_name, o.last_name, o.email,
                  o.status, o.payment_status, o.total_gross, o.total_before_additions,
                  o.total_tax, o.total_fee, o.currency, o.promo_code, o.created_at]
        end
      end
    end
  end
end
