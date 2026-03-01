# frozen_string_literal: true

class Api::V1::Auth::SessionsController < Devise::SessionsController
  respond_to :json

  private

  def respond_with(resource, _opts = {})
    if resource.persisted?
      render json: {
        data: {
          token: request.env["warden-jwt_auth.token"],
          user:  UserSerializer.new(resource).serializable_hash[:data]
        }
      }, status: :ok
    else
      render json: { error: "Invalid email or password" }, status: :unauthorized
    end
  end

  def respond_to_on_destroy
    if current_user
      render json: { message: "Logged out successfully" }, status: :ok
    else
      render json: { error: "No active session" }, status: :unauthorized
    end
  end
end
