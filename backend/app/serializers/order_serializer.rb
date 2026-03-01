# frozen_string_literal: true

class OrderSerializer
  include JSONAPI::Serializer
  attributes :short_id, :public_id, :status, :payment_status, :refund_status,
             :payment_gateway, :payment_provider, :first_name, :last_name, :email,
             :promo_code, :total_before_additions, :total_gross, :total_tax, :total_fee,
             :total_refunded, :currency, :locale, :reserved_until, :is_manually_created,
             :taxes_and_fees_rollup, :address, :notes, :created_at, :updated_at
  has_many :order_items, serializer: OrderItemSerializer
  has_many :attendees,   serializer: AttendeeSerializer
end
