class CreateCheckInLists < ActiveRecord::Migration[7.2]
  def change
    create_table :check_in_lists do |t|
      t.references :event, null: false, foreign_key: true
      t.string  :name,      null: false, limit: 255
      t.string  :short_id,  null: false
      t.jsonb   :product_ids
      t.boolean :expires_at_enabled, default: false
      t.timestamp :expires_at
      t.timestamp :activates_at
      t.text    :description
      t.boolean :allow_check_in_without_payment, default: false
      t.timestamp :deleted_at
      t.timestamps null: false
    end

    add_index :check_in_lists, :event_id
    add_index :check_in_lists, :short_id, unique: true
  end
end
