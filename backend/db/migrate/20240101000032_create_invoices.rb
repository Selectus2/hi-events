class CreateInvoices < ActiveRecord::Migration[7.2]
  def change
    create_table :invoices do |t|
      t.references :order, null: false, foreign_key: true
      t.references :event, null: false, foreign_key: true
      t.string  :invoice_number
      t.string  :status, default: "DRAFT"
      t.jsonb   :items
      t.jsonb   :taxes_and_fees
      t.decimal :subtotal,   precision: 14, scale: 2
      t.decimal :total_tax,  precision: 14, scale: 2
      t.decimal :total,      precision: 14, scale: 2
      t.string  :currency,   limit: 3
      t.text    :notes
      t.text    :payment_terms
      t.timestamp :due_date
      t.timestamp :deleted_at
      t.timestamps null: false
    end

    add_index :invoices, :order_id
  end
end
