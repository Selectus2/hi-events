# frozen_string_literal: true

class Domain::Tax::TaxAndFeeRollupService
  def initialize(order_item)
    @item    = order_item
    @product = order_item.product
  end

  def calculate!
    tfs        = @product.taxes_and_fees.active
    rollup     = []
    total_tax  = 0.0
    total_fee  = 0.0
    base_price = @item.total_before_additions.to_d

    tfs.each do |tf|
      amount = tf.calculation_type == "PERCENTAGE" ? (base_price * tf.rate / 100.0).round(2) : tf.rate * @item.quantity
      rollup << { "id" => tf.id, "name" => tf.name, "type" => tf.type,
                  "calculation_type" => tf.calculation_type, "rate" => tf.rate, "amount" => amount }
      tf.type == "TAX" ? total_tax += amount : total_fee += amount
    end

    @item.update!(total_tax: total_tax, total_service_fee: total_fee,
                  total_gross: base_price + total_tax + total_fee,
                  taxes_and_fees_rollup: rollup)
  end
end
