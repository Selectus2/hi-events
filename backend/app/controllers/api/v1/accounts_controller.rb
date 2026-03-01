# frozen_string_literal: true

class Api::V1::AccountsController < Api::V1::BaseController
  before_action :set_account

  def show
    authorize! :read, @account
    render json: { data: serialize(@account) }
  end

  def update
    authorize! :update, @account
    if @account.update(account_params)
      render json: { data: serialize(@account) }
    else
      render json: { errors: @account.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def stripe_connect
    authorize! :update, @account
    result = Domain::Payment::StripeConnectService.call(account: @account)
    if result[:success]
      render json: { data: { onboarding_url: result[:url] } }
    else
      render json: { error: result[:error] }, status: :unprocessable_entity
    end
  end

  private

  def set_account
    @account = ActsAsTenant.current_tenant
  end

  def account_params
    params.require(:account).permit(:name, :email, :currency_code, :timezone)
  end
end
