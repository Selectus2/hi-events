# frozen_string_literal: true

class QuestionAnswerSerializer
  include JSONAPI::Serializer
  attributes :answer, :created_at
  belongs_to :question, serializer: QuestionSerializer
  belongs_to :attendee, serializer: AttendeeSerializer
end
