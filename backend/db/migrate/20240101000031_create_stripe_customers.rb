class CreateStripeCustomers < ActiveRecord::Migration[7.2]
  def change
    create_table :stripe_customers do |t|
      t.references :user,  null: false, foreign_key: true
      t.string  :stripe_customer_id, null: false
      t.string  :stripe_account_id
      t.timestamp :deleted_at
      t.timestamps
    end

    add_index :stripe_customers, :stripe_customer_id, unique: true
  end
end
