# frozen_string_literal: true

module AccountScoped
  extend ActiveSupport::Concern

  included do
    before_action :set_current_tenant
  end

  private

  def set_current_tenant
    account = resolve_account
    raise ActiveRecord::RecordNotFound, "Account not found" if account.nil?

    ActsAsTenant.current_tenant = account
  end

  def resolve_account
    account_id = jwt_account_id
    return Account.find_by(id: account_id) if account_id

    # Fallback: first account the user belongs to (e.g. during tests)
    current_user&.accounts&.first
  end

  def jwt_account_id
    token = request.headers["Authorization"]&.split(" ")&.last
    return nil unless token

    payload = JWT.decode(
      token,
      ENV.fetch("DEVISE_JWT_SECRET_KEY") { Rails.application.credentials.secret_key_base },
      true,
      { algorithm: "HS256" }
    ).first

    payload["account_id"]
  rescue JWT::DecodeError
    nil
  end
end
