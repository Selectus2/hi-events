# frozen_string_literal: true

class Api::V1::OrganizersController < Api::V1::BaseController
  before_action :set_organizer, only: %i[show update destroy events]

  def index
    authorize! :read, Organizer
    organizers = Organizer.filter_by(filter_params).sort_by_param(params[:sort])
    paginated_response(organizers)
  end

  def show
    authorize! :read, @organizer
    render json: { data: serialize(@organizer) }
  end

  def create
    authorize! :create, Organizer
    organizer = Organizer.new(organizer_params)
    if organizer.save
      render json: { data: serialize(organizer) }, status: :created
    else
      render json: { errors: organizer.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    authorize! :update, @organizer
    if @organizer.update(organizer_params)
      render json: { data: serialize(@organizer) }
    else
      render json: { errors: @organizer.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    authorize! :destroy, @organizer
    @organizer.discard
    head :no_content
  end

  def events
    authorize! :read, Event
    events = Event.where(organizer: @organizer)
    paginated_response(events)
  end

  private

  def set_organizer
    @organizer = Organizer.find(params[:id] || params[:organizer_id])
  end

  def organizer_params
    params.require(:organizer).permit(:name, :email, :phone, :website, :description, :currency, :timezone)
  end

  def filter_params
    params.permit(filter: {})[:filter] || {}
  end
end
