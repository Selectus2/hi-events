# frozen_string_literal: true

class Api::V1::EventsController < Api::V1::BaseController
  before_action :set_event, only: %i[show update destroy update_status duplicate stats check_in_stats]

  def index
    authorize! :read, Event
    events = Event.includes(:organizer, :event_setting)
                  .filter_by(filter_params)
                  .sort_by_param(params[:sort])
    paginated_response(events)
  end

  def show
    authorize! :read, @event
    render json: { data: serialize(@event) }
  end

  def create
    authorize! :create, Event
    event = Event.new(event_params.merge(user: current_user))
    if event.save
      render json: { data: serialize(event) }, status: :created
    else
      render json: { errors: event.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    authorize! :update, @event
    if @event.update(event_params)
      render json: { data: serialize(@event) }
    else
      render json: { errors: @event.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    authorize! :destroy, @event
    @event.discard
    head :no_content
  end

  def update_status
    authorize! :update, @event
    if @event.update(status: params[:status])
      render json: { data: serialize(@event) }
    else
      render json: { errors: @event.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def duplicate
    authorize! :create, Event
    new_event = Application::Events::DuplicateEventService.new(@event).call
    render json: { data: serialize(new_event) }, status: :created
  end

  def stats
    authorize! :read, @event
    stat = @event.event_statistic
    render json: { data: stat }
  end

  def check_in_stats
    authorize! :read, @event
    checked_in = @event.attendees.joins(:attendee_check_ins).distinct.count
    total      = @event.attendees.count
    render json: { data: { checked_in: checked_in, total: total, percentage: total.zero? ? 0 : (checked_in.to_f / total * 100).round(1) } }
  end

  private

  def set_event
    @event = Event.find(params[:id] || params[:event_id])
  end

  def event_params
    params.require(:event).permit(
      :title, :description, :status, :currency, :timezone, :organizer_id,
      :start_date, :end_date, :location, :ticket_quantity_available,
      location_details: {}, attributes: {}
    )
  end

  def filter_params
    params.permit(filter: {})[:filter] || {}
  end
end
