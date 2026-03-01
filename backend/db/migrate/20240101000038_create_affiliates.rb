class CreateAffiliates < ActiveRecord::Migration[7.2]
  def change
    create_table :affiliates do |t|
      t.references :event, foreign_key: true
      t.string  :code,            null: false
      t.decimal :sales_volume,    precision: 14, scale: 2
      t.integer :unique_visitors, default: 0, null: false
      t.timestamp :deleted_at
      t.timestamps null: false
    end

    add_index :affiliates, :code, unique: true
    add_index :affiliates, :event_id
  end
end
