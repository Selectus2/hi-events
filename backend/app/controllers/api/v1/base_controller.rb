# frozen_string_literal: true

class Api::V1::BaseController < ActionController::API
  include PaginationHelper
  include AccountScoped

  before_action :authenticate_user!

  rescue_from CanCan::AccessDenied do |e|
    render json: { error: e.message }, status: :forbidden
  end

  rescue_from ActiveRecord::RecordNotFound do |e|
    render json: { error: e.message }, status: :not_found
  end

  rescue_from ActiveRecord::RecordInvalid do |e|
    render json: { errors: e.record.errors.full_messages }, status: :unprocessable_entity
  end

  def current_ability
    @current_ability ||= Ability.new(current_user, current_account_user)
  end

  def current_account_user
    @current_account_user ||= AccountUser.find_by(
      user: current_user,
      account: ActsAsTenant.current_tenant
    )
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
  rescue NameError
    raise "No serializer found for #{klass}"
  end

  def paginated_response(scope, serializer_class: nil)
    records, meta = paginate(scope)
    render json: { data: serialize(records, serializer_class: serializer_class), meta: meta }
  end
end
