# frozen_string_literal: true

class UpdateEventStatisticsJob < ApplicationJob
  queue_as :statistics

  def perform(event_id)
    event = Event.find(event_id)
    Domain::Statistics::EventStatisticsService.new(event).recalculate!

    daily = event.event_daily_statistics.find_or_initialize_by(date: Date.today)
    today_orders = event.orders.completed.where("DATE(created_at) = ?", Date.today)
    daily.update!(
      sales_total_gross:            today_orders.sum(:total_gross),
      sales_total_before_additions: today_orders.sum(:total_before_additions),
      total_tax:                    today_orders.sum(:total_tax),
      total_fee:                    today_orders.sum(:total_fee),
      total_refunded:               today_orders.sum(:total_refunded),
      orders_created:               today_orders.count,
      products_sold:                today_orders.joins(:order_items).sum("order_items.quantity")
    )
  end
end
