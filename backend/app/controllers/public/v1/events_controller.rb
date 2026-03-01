# frozen_string_literal: true

class Public::V1::EventsController < Public::V1::BaseController
  def show
    event = Event.unscoped.kept.find_by!(short_id: params[:event_id])
    ActsAsTenant.current_tenant = event.account
    render json: { data: serialize(event) }
  end
end
