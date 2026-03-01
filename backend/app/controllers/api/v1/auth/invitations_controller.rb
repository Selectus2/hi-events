# frozen_string_literal: true

class Api::V1::Auth::InvitationsController < ActionController::API
  def show
    account_user = AccountUser.joins(:user)
                              .find_by(users: { confirmation_token: params[:token] })
    if account_user
      render json: { data: AccountUserSerializer.new(account_user).serializable_hash[:data] }
    else
      render json: { error: "Invitation not found or expired" }, status: :not_found
    end
  end

  def accept
    result = Application::Auth::AcceptInvitationService.call(
      token: params[:token],
      **accept_params.to_h.symbolize_keys
    )
    if result[:success]
      render json: { message: "Invitation accepted" }, status: :ok
    else
      render json: { errors: result[:errors] }, status: :unprocessable_entity
    end
  end

  private

  def accept_params
    params.permit(:first_name, :last_name, :password, :timezone)
  end
end
