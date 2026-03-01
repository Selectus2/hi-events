class CreateAttendeeCheckIns < ActiveRecord::Migration[7.2]
  def change
    create_table :attendee_check_ins do |t|
      t.references :attendee,       null: false, foreign_key: { on_delete: :cascade }
      t.references :check_in_list,  null: true, foreign_key: true
      t.references :event,          null: false, foreign_key: true
      t.references :order,          foreign_key: true
      t.bigint  :created_by_user_id
      t.string  :short_id
      t.timestamp :deleted_at
      t.timestamps null: false
    end

    add_index :attendee_check_ins, :attendee_id
    add_foreign_key :attendee_check_ins, :users, column: :created_by_user_id
  end
end
