class CreateQuestionAndAnswerView < ActiveRecord::Migration[7.2]
  def up
    execute <<~SQL
      CREATE OR REPLACE VIEW question_and_answer_views AS
      SELECT
        q.id            AS question_id,
        q.event_id,
        q.belongs_to,
        q.type          AS question_type,
        a.first_name,
        a.last_name,
        a.id            AS attendee_id,
        qa.order_id,
        q.title,
        qa.answer,
        qa.id           AS question_answer_id
      FROM question_answers qa
        LEFT JOIN attendees a ON a.id = qa.attendee_id
        JOIN orders o ON qa.order_id = o.id
        JOIN questions q ON q.id = qa.question_id
    SQL
  end

  def down
    execute "DROP VIEW IF EXISTS question_and_answer_views"
  end
end
