# frozen_string_literal: true

class InvoiceSerializer
  include JSONAPI::Serializer
  attributes :invoice_number, :status, :items, :taxes_and_fees, :subtotal,
             :total_tax, :total, :currency, :notes, :payment_terms, :due_date, :created_at
end
