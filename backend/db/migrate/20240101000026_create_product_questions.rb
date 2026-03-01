class CreateProductQuestions < ActiveRecord::Migration[7.2]
  def change
    create_table :product_questions do |t|
      t.references :product,  null: false, foreign_key: { on_delete: :cascade }
      t.references :question, null: false, foreign_key: { on_delete: :cascade }
      t.timestamp :deleted_at
    end

    add_index :product_questions, [:product_id, :question_id], unique: true,
              where: "deleted_at IS NULL"
  end
end
