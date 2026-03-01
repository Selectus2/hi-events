class CreateMessages < ActiveRecord::Migration[7.2]
  def change
    create_table :messages do |t|
      t.references :event, null: false, foreign_key: true
      t.references :order, foreign_key: true
      t.bigint  :sent_by_user_id, null: false
      t.string  :subject,    null: false, limit: 255
      t.text    :message,    null: false
      t.string  :type,       null: false, limit: 40
      t.string  :status,     null: false, limit: 20
      t.jsonb   :recipient_ids
      t.jsonb   :attendee_ids
      t.jsonb   :product_ids
      t.timestamp :sent_at
      t.jsonb   :send_data
      t.timestamp :deleted_at
      t.timestamps null: false
    end

    add_foreign_key :messages, :users, column: :sent_by_user_id
  end
end
