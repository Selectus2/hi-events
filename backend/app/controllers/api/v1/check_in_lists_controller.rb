# frozen_string_literal: true

class Api::V1::CheckInListsController < Api::V1::BaseController
  before_action :set_event
  before_action :set_list, only: %i[show update destroy]

  def index
    authorize! :read, CheckInList
    lists = @event.check_in_lists
    render json: { data: serialize(lists) }
  end

  def show
    authorize! :read, @list
    render json: { data: serialize(@list) }
  end

  def create
    authorize! :create, CheckInList
    list = @event.check_in_lists.new(list_params)
    if list.save
      render json: { data: serialize(list) }, status: :created
    else
      render json: { errors: list.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    authorize! :update, @list
    if @list.update(list_params)
      render json: { data: serialize(@list) }
    else
      render json: { errors: @list.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    authorize! :destroy, @list
    @list.discard
    head :no_content
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end

  def set_list
    @list = @event.check_in_lists.find(params[:id])
  end

  def list_params
    params.require(:check_in_list).permit(
      :name, :expires_at_enabled, :expires_at,
      :allow_check_in_without_payment, product_ids: []
    )
  end
end
