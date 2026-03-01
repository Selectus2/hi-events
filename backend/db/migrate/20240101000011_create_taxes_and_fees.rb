class CreateTaxesAndFees < ActiveRecord::Migration[7.2]
  def change
    create_table :taxes_and_fees do |t|
      t.references :account,       null: false, foreign_key: true
      t.string  :name,             null: false, limit: 255
      t.string  :calculation_type, null: false, limit: 20
      t.decimal :rate,             null: false, precision: 10, scale: 3
      t.boolean :is_active,        default: true
      t.boolean :is_default,       default: false, null: false
      t.text    :description
      t.string  :type,             null: false, limit: 20
      t.timestamp :deleted_at
      t.timestamps
    end

    add_index :taxes_and_fees, :account_id
  end
end
