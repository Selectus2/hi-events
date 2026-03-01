class CreateProductTaxesAndFees < ActiveRecord::Migration[7.2]
  def change
    create_table :product_taxes_and_fees do |t|
      t.references :product,       null: false, foreign_key: { on_delete: :cascade }
      t.references :tax_and_fee,   null: false, foreign_key: { to_table: :taxes_and_fees, on_delete: :cascade }
    end

    add_index :product_taxes_and_fees, :product_id
    add_index :product_taxes_and_fees, :tax_and_fee_id
  end
end
