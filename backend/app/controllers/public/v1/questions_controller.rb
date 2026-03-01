# frozen_string_literal: true

class Public::V1::QuestionsController < Public::V1::BaseController
  def index
    event = Event.unscoped.kept.find_by!(short_id: params[:event_id])
    ActsAsTenant.current_tenant = event.account
    questions = event.questions.where(is_hidden: false).includes(:products)
    render json: { data: serialize(questions) }
  end
end
