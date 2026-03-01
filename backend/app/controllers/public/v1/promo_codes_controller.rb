# frozen_string_literal: true

class Public::V1::PromoCodesController < Public::V1::BaseController
  def show
    event = Event.unscoped.kept.find_by!(short_id: params[:event_id])
    ActsAsTenant.current_tenant = event.account
    promo_code = event.promo_codes.find_by!(code: params[:code])

    if promo_code.expired? || promo_code.usage_limit_reached?
      return render json: { error: "Promo code is not valid" }, status: :unprocessable_entity
    end

    render json: { data: serialize(promo_code) }
  end
end
