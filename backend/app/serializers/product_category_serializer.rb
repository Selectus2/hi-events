# frozen_string_literal: true

class ProductCategorySerializer
  include JSONAPI::Serializer
  attributes :name, :description, :is_hidden, :position, :created_at
end
