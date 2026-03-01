class CreateCapacityAssignments < ActiveRecord::Migration[7.2]
  def change
    create_table :capacity_assignments do |t|
      t.references :event, null: false, foreign_key: true
      t.string  :name,        null: false, limit: 255
      t.integer :capacity,    null: false
      t.integer :used_capacity, default: 0, null: false
      t.string  :status,      default: "ACTIVE"
      t.string  :applies_to,  default: "PRODUCTS"
      t.jsonb   :product_ids
      t.timestamp :deleted_at
      t.timestamps null: false
    end

    add_index :capacity_assignments, :event_id
  end
end
