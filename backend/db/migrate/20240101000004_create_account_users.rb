class CreateAccountUsers < ActiveRecord::Migration[7.2]
  def change
    create_table :account_users do |t|
      t.references :account, null: false, foreign_key: true
      t.references :user,    null: false, foreign_key: true
      t.string  :role, limit: 100
      t.string  :status, default: "INVITED", null: false, limit: 40
      t.boolean :is_account_owner, default: false, null: false
      t.bigint  :invited_by_user_id
      t.string  :invitation_token, limit: 64
      t.timestamp :invitation_accepted_at
      t.timestamp :last_login_at
      t.timestamp :deleted_at
      t.timestamps null: false, default: -> { "CURRENT_TIMESTAMP" }
    end

    add_index :account_users, :account_id
    add_index :account_users, :user_id
    add_index :account_users, :role
    add_index :account_users, [:account_id, :user_id, :role], unique: true
    add_foreign_key :account_users, :users, column: :invited_by_user_id
  end
end
