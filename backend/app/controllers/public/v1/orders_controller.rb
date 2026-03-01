# frozen_string_literal: true

class Public::V1::OrdersController < Public::V1::BaseController
  before_action :set_event

  def create
    result = Application::Orders::CreateOrderService.call(
      event:      @event,
      session_id: session_id,
      params:     create_params
    )
    if result[:success]
      render json: { data: serialize(result[:order]) }, status: :created
    else
      render json: { errors: result[:errors] }, status: :unprocessable_entity
    end
  end

  def show
    order = @event.orders.find_by!(short_id: params[:short_id])
    render json: { data: serialize(order) }
  end

  def complete
    order  = @event.orders.find_by!(short_id: params[:short_id])
    result = Application::Orders::CompleteOrderService.call(
      order: order, params: complete_params
    )
    if result[:success]
      render json: { data: serialize(order.reload) }
    else
      render json: { errors: result[:errors] }, status: :unprocessable_entity
    end
  end

  def await_offline_payment
    order = @event.orders.find_by!(short_id: params[:short_id])
    order.update!(payment_status: "AWAITING_OFFLINE_PAYMENT", status: "COMPLETED")
    SendOrderConfirmationJob.perform_later(order.id)
    render json: { data: serialize(order) }
  end

  def invoice
    order = @event.orders.find_by!(short_id: params[:short_id])
    pdf   = Domain::Orders::GenerateInvoicePdfService.call(order: order)
    send_data pdf, filename: "invoice-#{order.short_id}.pdf",
              type: "application/pdf", disposition: "inline"
  end

  private

  def set_event
    @event = Event.unscoped.kept.find_by!(short_id: params[:event_id])
    ActsAsTenant.current_tenant = @event.account
  end

  def session_id
    request.headers["X-Session-Id"] || SecureRandom.hex(20)
  end

  def create_params
    params.permit(order_items: %i[product_id product_price_id quantity])
  end

  def complete_params
    params.permit(
      :first_name, :last_name, :email, :payment_provider,
      address: {},
      attendees: [:first_name, :last_name, :email, :product_id, :product_price_id, :locale,
                  question_answers: [:question_id, answer: []]],
      question_answers: [:question_id, answer: []]
    )
  end
end
