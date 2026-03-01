# frozen_string_literal: true

class EventStatistic < ApplicationRecord
  belongs_to :event

  monetize :sales_total_gross_cents,            disable_validation: true, allow_nil: true
  monetize :sales_total_before_additions_cents, disable_validation: true, allow_nil: true
  monetize :total_tax_cents,                    disable_validation: true, allow_nil: true
  monetize :total_fee_cents,                    disable_validation: true, allow_nil: true
  monetize :total_refunded_cents,               disable_validation: true, allow_nil: true
end
