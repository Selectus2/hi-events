# frozen_string_literal: true

module Domain
  module Statistics
    class EventStatisticsService
      def initialize(event)
        @event = event
      end

      def recalculate!
        ActiveRecord::Base.transaction do
          update_overall_stats
          update_today_stats
        end
      end

      private

      def update_overall_stats
        completed_orders = @event.orders.completed

        stat = @event.event_statistic || @event.build_event_statistic
        stat.update!(
          sales_total_gross:            completed_orders.sum(:total_gross),
          sales_total_before_additions: completed_orders.sum(:total_before_additions),
          total_tax:                    completed_orders.sum(:total_tax),
          total_fee:                    completed_orders.sum(:total_fee),
          total_refunded:               completed_orders.sum(:total_refunded),
          orders_created:               completed_orders.count,
          products_sold:                 completed_orders.joins(:order_items).sum("order_items.quantity"),
          unique_visitors:              0
        )
      end

      def update_today_stats
        daily = @event.event_daily_statistics.find_or_initialize_by(date: Date.today)
        today_orders = @event.orders.completed.where("DATE(created_at) = ?", Date.today)

        daily.update!(
          sales_total_gross:            today_orders.sum(:total_gross),
          sales_total_before_additions: today_orders.sum(:total_before_additions),
          total_tax:                    today_orders.sum(:total_tax),
          total_fee:                    today_orders.sum(:total_fee),
          total_refunded:               today_orders.sum(:total_refunded),
          orders_created:               today_orders.count,
          products_sold:                 today_orders.joins(:order_items).sum("order_items.quantity")
        )
      end
    end
  end
end
