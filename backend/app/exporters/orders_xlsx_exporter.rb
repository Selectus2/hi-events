# frozen_string_literal: true

module Exporters
  class OrdersXlsxExporter
    def initialize(event)
      @event = event
    end

    def export
      package = Axlsx::Package.new
      wb = package.workbook

      wb.add_worksheet(name: "Orders") do |sheet|
        sheet.add_row ["Order ID", "First Name", "Last Name", "Email", "Status",
                       "Payment Status", "Total", "Currency", "Created At"]

        @event.orders.completed.each do |order|
          sheet.add_row [
            order.short_id,
            order.first_name,
            order.last_name,
            order.email,
            order.status,
            order.payment_status,
            order.total_gross,
            order.currency,
            order.created_at.strftime("%Y-%m-%d %H:%M")
          ]
        end
      end

      package.to_stream.read
    end
  end
end
