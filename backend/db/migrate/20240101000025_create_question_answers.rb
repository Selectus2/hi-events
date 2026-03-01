class CreateQuestionAnswers < ActiveRecord::Migration[7.2]
  def change
    create_table :question_answers do |t|
      t.references :question, null: false, foreign_key: true
      t.references :order,    null: false, foreign_key: true
      t.references :attendee, foreign_key: true
      t.references :product,  foreign_key: true
      t.jsonb   :answer
      t.timestamp :deleted_at
      t.timestamps null: false
    end

    add_index :question_answers, :question_id
    add_index :question_answers, :order_id
    add_index :question_answers, :attendee_id
  end
end
