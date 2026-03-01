class CreateProductPrices < ActiveRecord::Migration[7.2]
  def change
    create_table :product_prices do |t|
      t.references :product, null: false, foreign_key: { on_delete: :cascade }
      t.decimal :price,       null: false, precision: 14, scale: 2
      t.string  :label,       limit: 255
      t.timestamp :sale_start_date
      t.timestamp :sale_end_date
      t.integer :initial_quantity_available
      t.integer :quantity_sold, default: 0, null: false
      t.boolean :is_hidden,   default: false
      t.integer :position,    default: 1, null: false
      t.timestamp :deleted_at
      t.timestamps null: false
    end

    add_index :product_prices, :product_id
    add_index :product_prices, [:sale_start_date, :sale_end_date]
  end
end
