class CreateOrders < ActiveRecord::Migration[7.2]
  def change
    create_table :orders do |t|
      t.references :event,    null: false, foreign_key: true
      t.references :promo_code, foreign_key: true
      t.string  :short_id,    null: false, limit: 20
      t.string  :public_id,   null: false
      t.string  :status,      null: false
      t.string  :payment_status
      t.string  :refund_status
      t.string  :payment_gateway
      t.string  :first_name,  limit: 50
      t.string  :last_name,   limit: 50
      t.string  :email,       limit: 255
      t.string  :promo_code
      t.string  :session_id,  limit: 40
      t.decimal :total_before_additions, default: 0, precision: 14, scale: 2, null: false
      t.decimal :total_refunded,         default: 0, precision: 14, scale: 2, null: false
      t.decimal :total_gross,            default: 0, precision: 14, scale: 2, null: false
      t.decimal :total_tax,              default: 0, precision: 14, scale: 2, null: false
      t.decimal :total_fee,              default: 0, precision: 14, scale: 2, null: false
      t.string  :currency,    null: false, limit: 3
      t.timestamp :reserved_until
      t.boolean :is_manually_created, default: false, null: false
      t.jsonb   :point_in_time_data
      t.jsonb   :taxes_and_fees_rollup
      t.jsonb   :address
      t.text    :notes
      t.string  :locale,           default: "en"
      t.string  :payment_provider, limit: 50
      t.timestamp :deleted_at
      t.timestamps null: false
    end

    add_index :orders, :public_id, unique: true
    add_index :orders, :short_id
    add_index :orders, :session_id
    add_index :orders, :event_id
    add_index :orders, :status
    add_index :orders, :promo_code_id
  end
end
