# frozen_string_literal: true

class TaxAndFeeSerializer
  include JSONAPI::Serializer
  attributes :name, :calculation_type, :rate, :type, :is_active, :is_default, :description
end
