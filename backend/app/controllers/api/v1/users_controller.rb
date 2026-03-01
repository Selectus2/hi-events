# frozen_string_literal: true

class Api::V1::UsersController < Api::V1::BaseController
  before_action :set_user, only: %i[show update resend_invitation delete_invitation
                                    confirm_email_change cancel_email_change
                                    confirm_email resend_email_confirmation]

  def me
    render json: { data: serialize(current_user) }
  end

  def update_me
    if current_user.update(user_params)
      render json: { data: serialize(current_user) }
    else
      render json: { errors: current_user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def index
    authorize! :read, User
    account_user_ids = AccountUser.where(account: ActsAsTenant.current_tenant).pluck(:user_id)
    users = User.where(id: account_user_ids)
    render json: { data: serialize(users) }
  end

  def show
    authorize! :read, @user
    render json: { data: serialize(@user) }
  end

  def create
    authorize! :create, User
    result = Application::Users::InviteUserService.call(
      inviter: current_user,
      account: ActsAsTenant.current_tenant,
      **invite_params.to_h.symbolize_keys
    )
    if result[:success]
      render json: { data: serialize(result[:user]) }, status: :created
    else
      render json: { errors: result[:errors] }, status: :unprocessable_entity
    end
  end

  def update
    authorize! :update, @user
    if @user.update(user_params)
      render json: { data: serialize(@user) }
    else
      render json: { errors: @user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def resend_invitation
    authorize! :update, @user
    UserMailer.invitation(
      user:    @user,
      account: ActsAsTenant.current_tenant,
      inviter: current_user,
      role:    AccountUser.find_by(user: @user, account: ActsAsTenant.current_tenant)&.role
    ).deliver_later
    render json: { message: "Invitation resent" }
  end

  def delete_invitation
    authorize! :update, @user
    AccountUser.find_by(user: @user, account: ActsAsTenant.current_tenant)&.discard
    render json: { message: "Invitation deleted" }
  end

  def confirm_email_change
    @user.update(email: @user.pending_email, pending_email: nil)
    render json: { message: "Email change confirmed" }
  end

  def cancel_email_change
    @user.update(pending_email: nil)
    render json: { message: "Email change cancelled" }
  end

  def confirm_email
    @user.confirm
    render json: { message: "Email confirmed" }
  end

  def resend_email_confirmation
    @user.send_confirmation_instructions
    render json: { message: "Confirmation email resent" }
  end

  private

  def set_user
    @user = User.find(params[:id] || params[:user_id])
  end

  def user_params
    params.require(:user).permit(:first_name, :last_name, :timezone, :locale)
  end

  def invite_params
    params.require(:user).permit(:email, :first_name, :last_name, :role)
  end
end
