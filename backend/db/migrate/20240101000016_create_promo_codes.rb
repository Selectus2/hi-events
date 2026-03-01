class CreatePromoCodes < ActiveRecord::Migration[7.2]
  def change
    create_table :promo_codes do |t|
      t.references :event, null: false, foreign_key: true
      t.string  :code,          null: false, limit: 50
      t.decimal :discount,      default: 0, precision: 14, scale: 2, null: false
      t.string  :discount_type
      t.jsonb   :applicable_product_ids
      t.datetime :expiry_date
      t.integer :attendee_usage_count, default: 0, null: false
      t.integer :order_usage_count,    default: 0, null: false
      t.integer :max_allowed_usages
      t.timestamp :deleted_at
      t.timestamps null: false
    end

    add_index :promo_codes, :code
    add_index :promo_codes, :event_id
    add_index :promo_codes, :applicable_product_ids, using: :gin
  end
end
