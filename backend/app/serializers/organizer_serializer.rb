# frozen_string_literal: true

class OrganizerSerializer
  include JSONAPI::Serializer
  attributes :name, :email, :phone, :website, :description, :currency, :timezone, :created_at
end
