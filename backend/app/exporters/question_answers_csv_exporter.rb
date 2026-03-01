# frozen_string_literal: true

require "csv"

module Exporters
  class QuestionAnswersCsvExporter
    def initialize(event)
      @event = event
    end

    def export
      questions = @event.questions.order(:position)
      headers   = ["Order ID", "First Name", "Last Name", "Email"] + questions.map(&:title)

      answers_by_key = QuestionAnswer
        .joins(:question)
        .where(questions: { event_id: @event.id })
        .includes(:attendee, :question)
        .group_by { |qa| [qa.order_id, qa.attendee_id] }

      CSV.generate(headers: true) do |csv|
        csv << headers
        answers_by_key.each do |(order_id, _), answers|
          a = answers.first.attendee
          row = [order_id, a&.first_name, a&.last_name, a&.email]
          questions.each do |q|
            qa = answers.find { |x| x.question_id == q.id }
            row << (qa ? Array(qa.answer).join(", ") : "")
          end
          csv << row
        end
      end
    end
  end
end
