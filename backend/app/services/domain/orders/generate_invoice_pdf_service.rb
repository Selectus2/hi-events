# frozen_string_literal: true

class Domain::Orders::GenerateInvoicePdfService
  def self.call(**args) = new(**args).call

  def initialize(order:)
    @order = order
  end

  def call
    Domain::Pdf::InvoicePdfGenerator.new(@order).generate
  end
end
