class CreateProductCategories < ActiveRecord::Migration[7.2]
  def change
    create_table :product_categories do |t|
      t.references :event, null: false, foreign_key: { on_delete: :cascade }
      t.string  :name,        null: false, limit: 255
      t.text    :description
      t.boolean :is_hidden,   default: false
      t.integer :position,    default: 0, null: false
      t.timestamp :deleted_at
      t.timestamps null: false
    end

    add_index :product_categories, :event_id
  end
end
