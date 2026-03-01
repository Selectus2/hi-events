# frozen_string_literal: true

class Api::V1::Auth::PasswordsController < ActionController::API
  def create
    user = User.find_by(email: params[:email])
    user&.send_reset_password_instructions
    render json: { message: "If that email exists, reset instructions were sent" }, status: :ok
  end

  def edit
    user = User.with_reset_password_token(params[:token])
    if user
      render json: { valid: true }, status: :ok
    else
      render json: { error: "Invalid or expired token" }, status: :unprocessable_entity
    end
  end

  def update
    user = User.reset_password_by_token(
      reset_password_token:  params[:token],
      password:              params[:password],
      password_confirmation: params[:password_confirmation]
    )
    if user.errors.empty?
      render json: { message: "Password updated successfully" }, status: :ok
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end
end
