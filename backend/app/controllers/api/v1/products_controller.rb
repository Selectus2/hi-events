# frozen_string_literal: true

class Api::V1::ProductsController < Api::V1::BaseController
  before_action :set_event
  before_action :set_product, only: %i[show update destroy]

  def index
    authorize! :read, Product
    products = @event.products.includes(:product_prices, :taxes_and_fees)
    paginated_response(products)
  end

  def show
    authorize! :read, @product
    render json: { data: serialize(@product) }
  end

  def create
    authorize! :create, Product
    product = @event.products.new(product_params)
    if product.save
      render json: { data: serialize(product) }, status: :created
    else
      render json: { errors: product.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    authorize! :update, @product
    if @product.update(product_params)
      render json: { data: serialize(@product) }
    else
      render json: { errors: @product.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    authorize! :destroy, @product
    @product.discard
    head :no_content
  end

  def sort
    authorize! :update, Product
    params.require(:order).each_with_index do |product_id, idx|
      @event.products.where(id: product_id).update_all(position: idx + 1)
    end
    head :no_content
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end

  def set_product
    @product = @event.products.find(params[:id])
  end

  def product_params
    params.require(:product).permit(
      :title, :description, :type, :position, :max_per_order, :min_per_order,
      :sale_start_date, :sale_end_date, :is_hidden, :start_collapsed,
      :hide_before_sale_start_date, :hide_after_sale_end_date,
      :hide_when_sold_out, :show_quantity_remaining, :is_hidden_without_promo_code,
      :product_category_id,
      tax_and_fee_ids: []
    )
  end
end
