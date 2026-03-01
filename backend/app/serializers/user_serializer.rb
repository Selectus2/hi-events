# frozen_string_literal: true

class UserSerializer
  include JSONAPI::Serializer
  attributes :email, :first_name, :last_name, :timezone, :locale, :created_at
  attribute(:full_name) { |u| u.full_name }
end
