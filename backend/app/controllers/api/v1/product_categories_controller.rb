# frozen_string_literal: true

class Api::V1::ProductCategoriesController < Api::V1::BaseController
  before_action :set_event
  before_action :set_category, only: %i[show update destroy]

  def index
    authorize! :read, ProductCategory
    categories = @event.product_categories
    render json: { data: serialize(categories) }
  end

  def show
    authorize! :read, @category
    render json: { data: serialize(@category) }
  end

  def create
    authorize! :create, ProductCategory
    category = @event.product_categories.new(category_params)
    if category.save
      render json: { data: serialize(category) }, status: :created
    else
      render json: { errors: category.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    authorize! :update, @category
    if @category.update(category_params)
      render json: { data: serialize(@category) }
    else
      render json: { errors: @category.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    authorize! :destroy, @category
    @category.discard
    head :no_content
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end

  def set_category
    @category = @event.product_categories.find(params[:id])
  end

  def category_params
    params.require(:product_category).permit(:name, :description, :is_hidden, :position)
  end
end
