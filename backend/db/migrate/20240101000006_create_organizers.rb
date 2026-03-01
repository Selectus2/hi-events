class CreateOrganizers < ActiveRecord::Migration[7.2]
  def change
    create_table :organizers do |t|
      t.references :account, null: false, foreign_key: true
      t.string  :name,        null: false, limit: 255
      t.string  :email,       null: false, limit: 255
      t.string  :phone,       limit: 20
      t.string  :website,     limit: 255
      t.text    :description
      t.string  :currency,    limit: 3, default: "USD", null: false
      t.string  :timezone,    null: false
      t.timestamp :deleted_at
      t.timestamps null: false
    end
  end
end
