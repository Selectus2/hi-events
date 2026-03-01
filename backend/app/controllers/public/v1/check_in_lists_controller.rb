# frozen_string_literal: true

class Public::V1::CheckInListsController < Public::V1::BaseController
  before_action :set_list

  def show
    render json: { data: serialize(@list) }
  end

  def attendees
    attendees = @list.event.attendees.active.order(:last_name, :first_name)
    render json: { data: serialize(attendees) }
  end

  def attendee
    attendee = @list.event.attendees.find_by!(public_id: params[:public_id])
    render json: { data: serialize(attendee) }
  end

  def check_in
    attendee = @list.event.attendees.find_by!(public_id: params[:public_id])
    result   = Application::Attendees::CheckInAttendeeService.call(
      attendee: attendee, check_in_list: @list, user: nil
    )
    if result[:success]
      render json: { data: serialize(attendee.reload) }, status: :created
    else
      render json: { error: result[:error] }, status: :unprocessable_entity
    end
  end

  def undo_check_in
    check_in = AttendeeCheckIn.find(params[:check_in_id])
    check_in.discard
    head :no_content
  end

  private

  def set_list
    @list = CheckInList.find_by!(short_id: params[:short_id])
    ActsAsTenant.current_tenant = @list.event.account
  end
end
