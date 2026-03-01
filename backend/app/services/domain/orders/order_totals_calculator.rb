# frozen_string_literal: true

class Domain::Orders::OrderTotalsCalculator
  def initialize(order)
    @order = order
  end

  def recalculate!
    items = @order.order_items.to_a
    total_before = items.sum(&:total_before_additions)
    total_tax    = items.sum(&:total_tax)
    total_fee    = items.sum { |i| i.total_service_fee.to_d }
    total_gross  = items.sum { |i| (i.total_gross || i.total_before_additions + i.total_tax + i.total_service_fee.to_d) }
    rollup       = build_rollup(items)

    @order.update!(
      total_before_additions: total_before,
      total_tax:              total_tax,
      total_fee:              total_fee,
      total_gross:            total_gross,
      taxes_and_fees_rollup:  rollup
    )
  end

  private

  def build_rollup(items)
    items.flat_map { |i| i.taxes_and_fees_rollup || [] }
         .group_by { |r| r["id"] }
         .transform_values { |entries| entries.first.merge("amount" => entries.sum { |e| e["amount"].to_d }) }
         .values
  end
end
