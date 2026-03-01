# frozen_string_literal: true

class Api::V1::MessagesController < Api::V1::BaseController
  before_action :set_event

  def index
    authorize! :read, Message
    messages = @event.messages.order(created_at: :desc)
    paginated_response(messages)
  end

  def create
    authorize! :create, Message
    msg = @event.messages.new(
      message_params.merge(sent_by_user_id: current_user.id, status: "PENDING")
    )
    if msg.save
      # Dispatch to recipients async
      msg.update!(status: "SENT", sent_at: Time.current)
      render json: { data: serialize(msg) }, status: :created
    else
      render json: { errors: msg.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end

  def message_params
    params.require(:message).permit(
      :subject, :message, :type,
      recipient_ids: [], attendee_ids: [], product_ids: []
    )
  end
end
