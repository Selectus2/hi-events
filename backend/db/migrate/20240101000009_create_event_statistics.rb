class CreateEventStatistics < ActiveRecord::Migration[7.2]
  def change
    create_table :event_statistics do |t|
      t.references :event, null: false, foreign_key: true
      t.bigint  :unique_views,               default: 0, null: false
      t.bigint  :total_views,                default: 0, null: false
      t.decimal :sales_total_gross,          default: 0, precision: 14, scale: 2, null: false
      t.decimal :total_tax,                  default: 0, precision: 14, scale: 2, null: false
      t.decimal :sales_total_before_additions, default: 0, precision: 14, scale: 2, null: false
      t.decimal :total_fee,                  default: 0, precision: 14, scale: 2, null: false
      t.integer :products_sold,              default: 0, null: false
      t.integer :orders_created,             default: 0, null: false
      t.integer :attendees_registered,       default: 0, null: false
      t.decimal :total_refunded,             default: 0, precision: 14, scale: 2, null: false
      t.integer :version,                    default: 0, null: false
      t.timestamp :deleted_at
      t.timestamps null: false
    end

    add_index :event_statistics, :event_id
  end
end
