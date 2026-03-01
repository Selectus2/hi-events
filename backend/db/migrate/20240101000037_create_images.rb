class CreateImages < ActiveRecord::Migration[7.2]
  def change
    create_table :images do |t|
      t.bigint  :entity_id
      t.string  :entity_type, limit: 120
      t.string  :image_type,  limit: 40
      t.string  :filename,    limit: 255
      t.string  :disk,        limit: 20
      t.text    :path
      t.integer :size
      t.string  :mime_type,   limit: 50
      t.timestamp :deleted_at
      t.timestamps null: false, default: -> { "CURRENT_TIMESTAMP" }
    end

    add_index :images, :entity_id
    add_index :images, :entity_type
    add_index :images, :image_type
  end
end
