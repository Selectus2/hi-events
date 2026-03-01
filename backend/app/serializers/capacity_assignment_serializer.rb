# frozen_string_literal: true

class CapacityAssignmentSerializer
  include JSONAPI::Serializer
  attributes :name, :capacity, :used_capacity, :status, :applies_to, :product_ids
  attribute(:available_capacity) { |ca| ca.available_capacity }
end
