class CreateAttendees < ActiveRecord::Migration[7.2]
  def change
    create_table :attendees do |t|
      t.references :order,         null: false, foreign_key: { on_delete: :cascade }
      t.references :product,       null: false, foreign_key: { on_delete: :cascade }
      t.references :product_price, null: false, foreign_key: true
      t.references :event,         null: false, foreign_key: { on_delete: :cascade }
      t.string  :short_id,    null: false
      t.string  :public_id,   null: false
      t.string  :first_name,  default: "", null: false, limit: 255
      t.string  :last_name,   default: "", null: false, limit: 255
      t.string  :email,       null: false, limit: 255
      t.string  :status,      null: false, limit: 20
      t.string  :locale,      default: "en"
      t.text    :notes
      t.bigint  :checked_in_by
      t.timestamp :checked_in_at
      t.bigint  :checked_out_by
      t.timestamp :deleted_at
      t.timestamps null: false
    end

    add_index :attendees, :public_id
    add_index :attendees, :short_id
    add_index :attendees, :order_id
    add_index :attendees, :event_id
    add_foreign_key :attendees, :users, column: :checked_in_by
    add_foreign_key :attendees, :users, column: :checked_out_by
  end
end
