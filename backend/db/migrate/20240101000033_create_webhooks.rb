class CreateWebhooks < ActiveRecord::Migration[7.2]
  def change
    create_table :webhooks do |t|
      t.references :event, null: false, foreign_key: true
      t.string  :url,         null: false
      t.jsonb   :event_types, null: false, default: []
      t.boolean :is_active,   default: true
      t.string  :secret
      t.timestamp :deleted_at
      t.timestamps null: false
    end

    add_index :webhooks, :event_id
  end
end
