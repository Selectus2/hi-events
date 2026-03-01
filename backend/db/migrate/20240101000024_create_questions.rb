class CreateQuestions < ActiveRecord::Migration[7.2]
  def change
    create_table :questions do |t|
      t.references :event, null: false, foreign_key: true
      t.text    :title,      null: false
      t.boolean :required,   default: false, null: false
      t.boolean :is_hidden,  default: false, null: false
      t.string  :question_type, column: :type
      t.jsonb   :options
      t.string  :belongs_to, null: false
      t.text    :description
      t.integer :position,   default: 1, null: false
      t.timestamp :deleted_at
      t.timestamps null: false
    end
  end
end
