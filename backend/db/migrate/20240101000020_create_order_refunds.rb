class CreateOrderRefunds < ActiveRecord::Migration[7.2]
  def change
    create_table :order_refunds do |t|
      t.references :order, null: false, foreign_key: true
      t.decimal :amount,   null: false, precision: 14, scale: 2
      t.string  :currency, null: false, limit: 3
      t.string  :status,   null: false
      t.string  :payment_provider
      t.string  :payment_provider_refund_id
      t.text    :notes
      t.jsonb   :refund_data
      t.timestamp :deleted_at
      t.timestamps null: false
    end

    add_index :order_refunds, :order_id
  end
end
