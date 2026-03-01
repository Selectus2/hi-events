class CreateOrderItems < ActiveRecord::Migration[7.2]
  def change
    create_table :order_items do |t|
      t.references :order,         null: false, foreign_key: { on_delete: :cascade }
      t.references :product,       null: false, foreign_key: true
      t.references :product_price, null: false, foreign_key: true
      t.string  :item_name
      t.string  :product_type, limit: 40
      t.integer :quantity,     null: false
      t.decimal :price,        null: false, precision: 14, scale: 2
      t.decimal :price_before_discount, precision: 14, scale: 2
      t.decimal :total_before_additions, null: false, precision: 14, scale: 2
      t.decimal :total_tax,    default: 0, precision: 14, scale: 2, null: false
      t.decimal :total_gross,  precision: 14, scale: 2
      t.decimal :total_service_fee, default: 0, precision: 14, scale: 2
      t.jsonb   :taxes_and_fees_rollup
      t.timestamp :deleted_at
    end

    add_index :order_items, :order_id
    add_index :order_items, :product_id
    add_index :order_items, :product_price_id
  end
end
