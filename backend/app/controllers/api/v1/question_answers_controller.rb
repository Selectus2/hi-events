# frozen_string_literal: true

class Api::V1::QuestionAnswersController < Api::V1::BaseController
  before_action :set_event

  def index
    authorize! :read, QuestionAnswer
    question = @event.questions.find(params[:question_id])
    answers  = question.question_answers.includes(:attendee, :order)
    paginated_response(answers)
  end

  def update
    authorize! :update, QuestionAnswer
    answer = QuestionAnswer.find(params[:answer_id])
    if answer.update(answer: params[:answer])
      render json: { data: serialize(answer) }
    else
      render json: { errors: answer.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def export
    authorize! :read, QuestionAnswer
    GenerateExportJob.perform_later(
      resource: "question_answers", event_id: @event.id,
      format: "csv", user_id: current_user.id
    )
    render json: { message: "Export queued." }
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end
end
