class CreateOutgoingMessages < ActiveRecord::Migration[7.2]
  def change
    create_table :outgoing_messages do |t|
      t.references :event,    foreign_key: true
      t.references :order,    foreign_key: true
      t.references :attendee, foreign_key: true
      t.string  :type,    null: false, limit: 60
      t.string  :status,  default: "PENDING"
      t.string  :to_email
      t.string  :to_name
      t.text    :error_message
      t.jsonb   :message_data
      t.timestamp :sent_at
      t.timestamp :deleted_at
      t.timestamps null: false
    end
  end
end
