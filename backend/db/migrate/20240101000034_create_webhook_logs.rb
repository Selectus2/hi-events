class CreateWebhookLogs < ActiveRecord::Migration[7.2]
  def change
    create_table :webhook_logs do |t|
      t.references :webhook, null: false, foreign_key: true
      t.string  :event_type
      t.integer :response_status
      t.text    :request_body
      t.text    :response_body
      t.boolean :was_successful, default: false
      t.integer :attempt_number, default: 1
      t.timestamp :deleted_at
      t.timestamps null: false
    end

    add_index :webhook_logs, :webhook_id
  end
end
