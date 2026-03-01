# frozen_string_literal: true

class Public::V1::BaseController < ActionController::API
  rescue_from ActiveRecord::RecordNotFound do |e|
    render json: { error: e.message }, status: :not_found
  end

  rescue_from ActiveRecord::RecordInvalid do |e|
    render json: { errors: e.record.errors.full_messages }, status: :unprocessable_entity
  end

  private

  def serialize(resource, serializer_class: nil, options: {})
    klass = serializer_class || default_serializer(resource)
    if resource.respond_to?(:each)
      klass.new(resource.to_a, options).serializable_hash[:data]
    else
      klass.new(resource, options).serializable_hash[:data]
    end
  end

  def default_serializer(resource)
    klass = resource.respond_to?(:first) ? resource.first&.class : resource.class
    "#{klass.name}Serializer".constantize
  end
end
