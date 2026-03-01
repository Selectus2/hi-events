# frozen_string_literal: true

class Api::V1::Auth::RegistrationsController < ActionController::API
  def create
    result = Application::Auth::RegisterUserService.call(registration_params)

    if result[:success]
      render json: { data: UserSerializer.new(result[:user]).serializable_hash[:data] }, status: :created
    else
      render json: { errors: result[:errors] }, status: :unprocessable_entity
    end
  end

  private

  def registration_params
    params.require(:user).permit(:first_name, :last_name, :email, :password, :timezone,
                                 account: [:name, :currency_code, :timezone])
  end
end
