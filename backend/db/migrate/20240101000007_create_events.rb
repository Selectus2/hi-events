class CreateEvents < ActiveRecord::Migration[7.2]
  def change
    create_table :events do |t|
      t.string  :title,       null: false, limit: 255
      t.references :account,  null: false, foreign_key: { on_delete: :cascade, on_update: :cascade }
      t.references :user,     null: false, foreign_key: { on_delete: :cascade }
      t.references :organizer, foreign_key: true
      t.timestamp :start_date
      t.timestamp :end_date
      t.text    :description
      t.string  :status
      t.jsonb   :location_details
      t.string  :currency,    limit: 3, default: "USD", null: false
      t.string  :timezone
      t.jsonb   :attributes
      t.string  :location,    limit: 255
      t.string  :short_id,    null: false, limit: 32
      t.integer :ticket_quantity_available
      t.timestamp :deleted_at
      t.timestamps null: false
    end

    add_index :events, :account_id
    add_index :events, :user_id
    add_index :events, :organizer_id
    add_index :events, :short_id, unique: true
  end
end
