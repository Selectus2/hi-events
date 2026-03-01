# frozen_string_literal: true

class Api::V1::AttendeesController < Api::V1::BaseController
  before_action :set_event
  before_action :set_attendee, only: %i[show update resend_ticket check_in]

  def index
    authorize! :read, Attendee
    attendees = @event.attendees
                      .filter_by(filter_params)
                      .sort_by_param(params[:sort])
                      .includes(:product, :order)
    paginated_response(attendees)
  end

  def show
    authorize! :read, @attendee
    render json: { data: serialize(@attendee) }
  end

  def create
    authorize! :create, Attendee
    attendee = @event.attendees.new(attendee_params.merge(order_id: params[:order_id]))
    attendee.short_id  = ShortId.generate
    attendee.public_id = ShortId.public_id
    if attendee.save
      render json: { data: serialize(attendee) }, status: :created
    else
      render json: { errors: attendee.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    authorize! :update, @attendee
    if @attendee.update(attendee_params)
      render json: { data: serialize(@attendee) }
    else
      render json: { errors: @attendee.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def resend_ticket
    authorize! :update, @attendee
    SendAttendeeTicketJob.perform_later(@attendee.id)
    render json: { message: "Ticket resend queued" }
  end

  def check_in
    authorize! :update, @attendee
    result = Application::Attendees::CheckInAttendeeService.call(
      attendee: @attendee, user: current_user,
      check_in_list_id: params[:check_in_list_id]
    )
    if result[:success]
      render json: { data: serialize(@attendee.reload) }
    else
      render json: { error: result[:error] }, status: :unprocessable_entity
    end
  end

  def export
    authorize! :read, Attendee
    GenerateExportJob.perform_later(
      resource: "attendees", event_id: @event.id,
      format: params[:format] || "csv", user_id: current_user.id
    )
    render json: { message: "Export queued." }
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end

  def set_attendee
    @attendee = @event.attendees.find_by!(public_id: params[:id])
  end

  def attendee_params
    params.require(:attendee).permit(:first_name, :last_name, :email, :status, :notes,
                                     :product_id, :product_price_id, :locale)
  end

  def filter_params
    params.permit(filter: {})[:filter] || {}
  end
end
