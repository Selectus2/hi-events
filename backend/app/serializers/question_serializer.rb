# frozen_string_literal: true

class QuestionSerializer
  include JSONAPI::Serializer
  attributes :title, :description, :type, :required, :is_hidden, :belongs_to, :position, :options
  attribute(:product_ids) { |q| q.product_questions.pluck(:product_id) }
end
