# frozen_string_literal: true

class Domain::Capacity::CapacityValidationService
  def initialize(order)
    @order = order
    @event = order.event
  end

  def validate
    errors = []
    @order.order_items.each do |item|
      price = item.product_price
      if price.initial_quantity_available.present?
        avail = price.initial_quantity_available - price.quantity_sold
        errors << "#{item.product&.title} only has #{avail} remaining" if item.quantity > avail
      end
      @event.capacity_assignments
            .where(status: "ACTIVE")
            .select { |ca| Array(ca.product_ids).map(&:to_i).include?(item.product_id) }
            .each do |ca|
              errors << "#{ca.name} is over capacity" if item.quantity > ca.available_capacity
            end
    end
    { valid: errors.empty?, errors: errors }
  end
end
