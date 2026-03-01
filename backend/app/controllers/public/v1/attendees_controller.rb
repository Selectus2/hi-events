# frozen_string_literal: true

class Public::V1::AttendeesController < Public::V1::BaseController
  def show
    event = Event.unscoped.kept.find_by!(short_id: params[:event_id])
    ActsAsTenant.current_tenant = event.account
    attendee = event.attendees.find_by!(short_id: params[:short_id])
    render json: { data: serialize(attendee) }
  end
end
