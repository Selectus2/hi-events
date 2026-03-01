# frozen_string_literal: true

class Public::V1::OrganizersController < Public::V1::BaseController
  def show
    organizer = Organizer.unscoped.kept.find(params[:organizer_id])
    ActsAsTenant.current_tenant = organizer.account
    render json: { data: serialize(organizer) }
  end

  def events
    organizer = Organizer.unscoped.kept.find(params[:organizer_id])
    ActsAsTenant.current_tenant = organizer.account
    events = organizer.events.live
    render json: { data: serialize(events) }
  end
end
