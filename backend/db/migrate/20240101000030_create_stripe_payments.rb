class CreateStripePayments < ActiveRecord::Migration[7.2]
  def change
    create_table :stripe_payments do |t|
      t.references :order, null: false, foreign_key: true
      t.string  :payment_intent_id,    null: false
      t.string  :charge_id
      t.string  :payment_method_id
      t.bigint  :amount_received
      t.bigint  :application_fee_amount
      t.json    :last_error
      t.string  :connected_account_id, limit: 50
      t.timestamp :deleted_at
      t.timestamps
    end
  end
end
