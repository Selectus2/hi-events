# frozen_string_literal: true

class Api::V1::ReportsController < Api::V1::BaseController
  ALLOWED_TYPES = %w[sales_by_product sales_by_day check_in_summary attendee_summary promo_code_usage].freeze

  def show
    event = Event.find(params[:event_id])
    authorize! :read, event
    unless ALLOWED_TYPES.include?(params[:report_type])
      return render json: { error: "Unknown report type" }, status: :not_found
    end
    data = Domain::Statistics::EventStatisticsService.new(event).report(params[:report_type])
    render json: { data: data }
  end
end
