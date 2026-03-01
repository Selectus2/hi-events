# frozen_string_literal: true

class AccountSerializer
  include JSONAPI::Serializer
  attributes :name, :email, :currency_code, :timezone, :stripe_account_id,
             :short_id, :stripe_connect_setup_complete, :account_verified_at,
             :is_manually_verified, :created_at
end
