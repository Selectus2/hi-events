# frozen_string_literal: true

class AccountUserSerializer
  include JSONAPI::Serializer
  attributes :role, :status, :is_account_owner, :last_login_at, :created_at
  belongs_to :user, serializer: UserSerializer
end
