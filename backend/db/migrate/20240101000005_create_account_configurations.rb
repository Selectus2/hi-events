class CreateAccountConfigurations < ActiveRecord::Migration[7.2]
  def change
    create_table :account_configurations do |t|
      t.references :account, null: false, foreign_key: true
      t.string  :key,   null: false
      t.text    :value
      t.string  :type,  default: "string"
      t.timestamps
    end

    add_index :account_configurations, [:account_id, :key], unique: true
  end
end
