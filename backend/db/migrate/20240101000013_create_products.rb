class CreateProducts < ActiveRecord::Migration[7.2]
  def change
    create_table :products do |t|
      t.string  :title,       null: false, limit: 255
      t.references :event, null: false, foreign_key: { on_delete: :cascade }
      t.references :product_category, foreign_key: true
      t.timestamp :sale_start_date
      t.timestamp :sale_end_date
      t.integer :max_per_order
      t.integer :min_per_order
      t.text    :description
      t.decimal :sales_volume,      default: 0, precision: 14, scale: 2, null: false
      t.decimal :sales_tax_volume,  default: 0, precision: 14, scale: 2, null: false
      t.boolean :hide_before_sale_start_date, default: false, null: false
      t.boolean :hide_after_sale_end_date,    default: false, null: false
      t.boolean :hide_when_sold_out,          default: false, null: false
      t.boolean :show_quantity_remaining,     default: false, null: false
      t.boolean :is_hidden_without_promo_code, default: false, null: false
      t.boolean :is_hidden,                   default: false
      t.boolean :start_collapsed,             default: false
      t.integer :position, column: :order,   null: false
      t.string  :type,      default: "PAID",  null: false, limit: 20
      t.timestamp :deleted_at
      t.timestamps null: false
    end

    add_index :products, :event_id
  end
end
