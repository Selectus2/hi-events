# frozen_string_literal: true

class Public::V1::ProductsController < Public::V1::BaseController
  def index
    event = Event.unscoped.kept.find_by!(short_id: params[:event_id])
    ActsAsTenant.current_tenant = event.account
    products = event.products.visible.includes(:product_prices, :taxes_and_fees)
    render json: { data: serialize(products) }
  end
end
