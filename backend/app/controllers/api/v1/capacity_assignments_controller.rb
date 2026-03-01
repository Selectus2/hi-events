# frozen_string_literal: true

class Api::V1::CapacityAssignmentsController < Api::V1::BaseController
  before_action :set_event
  before_action :set_assignment, only: %i[show update destroy]

  def index
    authorize! :read, CapacityAssignment
    assignments = @event.capacity_assignments
    render json: { data: serialize(assignments) }
  end

  def show
    authorize! :read, @assignment
    render json: { data: serialize(@assignment) }
  end

  def create
    authorize! :create, CapacityAssignment
    assignment = @event.capacity_assignments.new(assignment_params)
    if assignment.save
      render json: { data: serialize(assignment) }, status: :created
    else
      render json: { errors: assignment.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    authorize! :update, @assignment
    if @assignment.update(assignment_params)
      render json: { data: serialize(@assignment) }
    else
      render json: { errors: @assignment.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    authorize! :destroy, @assignment
    @assignment.discard
    head :no_content
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end

  def set_assignment
    @assignment = @event.capacity_assignments.find(params[:id])
  end

  def assignment_params
    params.require(:capacity_assignment).permit(
      :name, :capacity, :status, :applies_to, product_ids: []
    )
  end
end
