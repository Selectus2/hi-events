class CreateAccounts < ActiveRecord::Migration[7.2]
  def change
    create_table :accounts do |t|
      t.string  :name,                          null: false
      t.string  :email,                         null: false
      t.string  :currency_code, limit: 3,       default: "USD", null: false
      t.string  :timezone
      t.string  :stripe_account_id, limit: 50
      t.string  :short_id, limit: 20,           null: false
      t.boolean :stripe_connect_setup_complete,  default: false
      t.string  :stripe_connect_account_type
      t.boolean :is_manually_verified,           default: false
      t.timestamp :account_verified_at
      t.timestamp :deleted_at
      t.timestamps
    end
  end
end
