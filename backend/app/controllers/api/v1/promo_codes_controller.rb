# frozen_string_literal: true

class Api::V1::PromoCodesController < Api::V1::BaseController
  before_action :set_event
  before_action :set_promo_code, only: %i[show update destroy]

  def index
    authorize! :read, PromoCode
    codes = @event.promo_codes
    paginated_response(codes)
  end

  def show
    authorize! :read, @promo_code
    render json: { data: serialize(@promo_code) }
  end

  def create
    authorize! :create, PromoCode
    promo_code = @event.promo_codes.new(promo_code_params)
    if promo_code.save
      render json: { data: serialize(promo_code) }, status: :created
    else
      render json: { errors: promo_code.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    authorize! :update, @promo_code
    if @promo_code.update(promo_code_params)
      render json: { data: serialize(@promo_code) }
    else
      render json: { errors: @promo_code.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    authorize! :destroy, @promo_code
    @promo_code.discard
    head :no_content
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end

  def set_promo_code
    @promo_code = @event.promo_codes.find(params[:id])
  end

  def promo_code_params
    params.require(:promo_code).permit(
      :code, :discount, :discount_type, :expiry_date, :max_allowed_usages,
      applicable_product_ids: []
    )
  end
end
