# frozen_string_literal: true

class Api::V1::QuestionsController < Api::V1::BaseController
  before_action :set_event
  before_action :set_question, only: %i[show update destroy]

  def index
    authorize! :read, Question
    questions = @event.questions.includes(:products)
    render json: { data: serialize(questions) }
  end

  def show
    authorize! :read, @question
    render json: { data: serialize(@question) }
  end

  def create
    authorize! :create, Question
    question = @event.questions.new(question_params)
    if question.save
      render json: { data: serialize(question) }, status: :created
    else
      render json: { errors: question.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    authorize! :update, @question
    if @question.update(question_params)
      render json: { data: serialize(@question) }
    else
      render json: { errors: @question.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    authorize! :destroy, @question
    @question.discard
    head :no_content
  end

  def sort
    authorize! :update, Question
    params.require(:order).each_with_index do |qid, idx|
      @event.questions.where(id: qid).update_all(position: idx + 1)
    end
    head :no_content
  end

  def export
    authorize! :read, Question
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

  def set_question
    @question = @event.questions.find(params[:id] || params[:question_id])
  end

  def question_params
    params.require(:question).permit(
      :title, :description, :type, :required, :is_hidden,
      :belongs_to, :position, options: [], product_ids: []
    )
  end
end
