# frozen_string_literal: true

require "prawn"

class Domain::Pdf::TicketPdfGenerator
  def initialize(attendee)
    @attendee = attendee
    @event    = attendee.event
    @product  = attendee.product
    @order    = attendee.order
  end

  def generate
    Prawn::Document.new(page_size: [283, 566]) do |pdf|
      pdf.font_size 10

      pdf.text @event.title, size: 16, style: :bold, align: :center
      pdf.move_down 5
      pdf.text @event.start_date&.strftime("%A, %B %-d, %Y at %I:%M %p").to_s, align: :center
      pdf.text @event.location.to_s, align: :center if @event.location.present?
      pdf.move_down 15

      pdf.text "Ticket: #{@product.title}", style: :bold
      pdf.text "#{@attendee.first_name} #{@attendee.last_name}"
      pdf.text @attendee.email
      pdf.move_down 10

      pdf.text "Order: #{@order.short_id}", size: 8
      pdf.text "ID: #{@attendee.short_id}",  size: 8
      pdf.move_down 5
      pdf.text @attendee.public_id, align: :center, size: 7
    end.render
  end
end
