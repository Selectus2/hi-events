# frozen_string_literal: true

module Exporters
  class AttendeesXlsxExporter
    def initialize(event)
      @event = event
    end

    def export
      package = Axlsx::Package.new
      wb = package.workbook

      wb.add_worksheet(name: "Attendees") do |sheet|
        sheet.add_row ["Attendee ID", "First Name", "Last Name", "Email",
                       "Product", "Status", "Order ID", "Created At"]

        @event.attendees.includes(:product, :order).each do |attendee|
          sheet.add_row [
            attendee.short_id,
            attendee.first_name,
            attendee.last_name,
            attendee.email,
            attendee.product&.title,
            attendee.status,
            attendee.order&.short_id,
            attendee.created_at.strftime("%Y-%m-%d %H:%M")
          ]
        end
      end

      package.to_stream.read
    end
  end
end
