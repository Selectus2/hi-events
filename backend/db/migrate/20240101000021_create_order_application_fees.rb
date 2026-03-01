class CreateOrderApplicationFees < ActiveRecord::Migration[7.2]
  def change
    create_table :order_application_fees do |t|
      t.references :order, null: false, foreign_key: true
      t.decimal :fee_amount,          precision: 14, scale: 2
      t.decimal :original_fee_amount, precision: 14, scale: 2
      t.string  :currency, limit: 3
      t.string  :status
      t.string  :payment_provider
      t.jsonb   :fee_data
      t.timestamp :deleted_at
      t.timestamps null: false
    end
  end
end
