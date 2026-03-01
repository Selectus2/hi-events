# frozen_string_literal: true

class Api::V1::OrdersController < Api::V1::BaseController
  before_action :set_event
  before_action :set_order, only: %i[show update message refund resend_confirmation cancel mark_as_paid invoice]

  def index
    authorize! :read, Order
    orders = @event.orders.completed
                   .filter_by(filter_params)
                   .sort_by_param(params[:sort])
                   .includes(:attendees, :order_items)
    paginated_response(orders)
  end

  def show
    authorize! :read, @order
    render json: { data: serialize(@order) }
  end

  def update
    authorize! :update, @order
    if @order.update(order_params)
      render json: { data: serialize(@order) }
    else
      render json: { errors: @order.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def message
    authorize! :update, @order
    OrderMailer.message(@order, subject: params[:subject], body: params[:message]).deliver_later
    render json: { message: "Message sent" }
  end

  def refund
    authorize! :update, @order
    result = Application::Orders::RefundOrderService.call(
      order: @order, amount: params[:amount], reason: params[:reason]
    )
    if result[:success]
      render json: { data: serialize(@order.reload) }
    else
      render json: { error: result[:error] }, status: :unprocessable_entity
    end
  end

  def resend_confirmation
    authorize! :update, @order
    SendOrderConfirmationJob.perform_later(@order.id)
    render json: { message: "Confirmation email queued" }
  end

  def cancel
    authorize! :update, @order
    result = Application::Orders::CancelOrderService.call(order: @order)
    if result[:success]
      render json: { data: serialize(@order.reload) }
    else
      render json: { error: result[:error] }, status: :unprocessable_entity
    end
  end

  def mark_as_paid
    authorize! :update, @order
    result = Application::Orders::MarkOrderAsPaidService.call(order: @order, user: current_user)
    if result[:success]
      render json: { data: serialize(@order.reload) }
    else
      render json: { error: result[:error] }, status: :unprocessable_entity
    end
  end

  def invoice
    authorize! :read, @order
    pdf = Domain::Orders::GenerateInvoicePdfService.call(order: @order)
    send_data pdf, filename: "invoice-#{@order.short_id}.pdf",
              type: "application/pdf", disposition: "inline"
  end

  def export
    authorize! :read, Order
    GenerateExportJob.perform_later(
      resource: "orders", event_id: @event.id,
      format: params[:format] || "csv", user_id: current_user.id
    )
    render json: { message: "Export queued. You will receive an email when ready." }
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end

  def set_order
    @order = @event.orders.find(params[:id])
  end

  def order_params
    params.require(:order).permit(:first_name, :last_name, :email, :notes, address: {})
  end

  def filter_params
    params.permit(filter: {})[:filter] || {}
  end
end
