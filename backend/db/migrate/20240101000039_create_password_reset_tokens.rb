class CreatePasswordResetTokens < ActiveRecord::Migration[7.2]
  def change
    create_table :password_reset_tokens do |t|
      t.string  :email, null: false
      t.string  :token, null: false
      t.string  :ip_address
      t.string  :user_agent
      t.timestamp :created_at
      t.timestamp :deleted_at
    end

    add_index :password_reset_tokens, :email
    add_index :password_reset_tokens, :token
  end
end
