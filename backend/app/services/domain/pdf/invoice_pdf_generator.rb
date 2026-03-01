# frozen_string_literal: true

require "prawn"
require "prawn/table"

class Domain::Pdf::InvoicePdfGenerator
  def initialize(order)
    @order = order
    @event = order.event
  end

  def generate
    Prawn::Document.new(page_size: "A4") do |pdf|
      pdf.font_size 12

      pdf.text "INVOICE", size: 24, style: :bold
      pdf.text "Order: #{@order.short_id}"
      pdf.text "Event: #{@event.title}"
      pdf.text "Date: #{@order.created_at.strftime("%Y-%m-%d")}"
      pdf.move_down 20

      pdf.text "Bill To:", style: :bold
      pdf.text "#{@order.first_name} #{@order.last_name}"
      pdf.text @order.email.to_s
      pdf.move_down 20

      rows = @order.order_items.map do |item|
        [
          item.item_name || item.product&.title || "Item",
          item.quantity.to_s,
          fmt(@order.currency, item.price),
          fmt(@order.currency, item.total_gross || item.total_before_additions)
        ]
      end

      pdf.table([%w[Item Qty Price Total]] + rows, header: true, width: pdf.bounds.width) do
        row(0).font_style = :bold
        row(0).background_color = "DDDDDD"
      end

      pdf.move_down 10
      pdf.text "Subtotal: #{fmt(@order.currency, @order.total_before_additions)}", align: :right
      pdf.text "Tax:      #{fmt(@order.currency, @order.total_tax)}",              align: :right
      pdf.text "Fees:     #{fmt(@order.currency, @order.total_fee)}",              align: :right
      pdf.text "TOTAL:    #{fmt(@order.currency, @order.total_gross)}",
               size: 14, style: :bold, align: :right
    end.render
  end

  private

  def fmt(currency, amount)
    "#{currency} #{"%.2f" % amount.to_f}"
  end
end
