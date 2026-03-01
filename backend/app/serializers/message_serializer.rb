# frozen_string_literal: true

class MessageSerializer
  include JSONAPI::Serializer
  attributes :subject, :message, :type, :status, :sent_at, :created_at,
             :recipient_ids, :attendee_ids, :product_ids
end
