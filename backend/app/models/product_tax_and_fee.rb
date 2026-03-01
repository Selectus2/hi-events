# frozen_string_literal: true

class ProductTaxAndFee < ApplicationRecord
  belongs_to :product
  belongs_to :tax_and_fee
end
