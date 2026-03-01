class AddTrgmIndexesToAttendees < ActiveRecord::Migration[7.2]
  def up
    execute "CREATE INDEX IF NOT EXISTS idx_attendees_first_name_trgm ON attendees USING gin (first_name gin_trgm_ops)"
    execute "CREATE INDEX IF NOT EXISTS idx_attendees_last_name_trgm  ON attendees USING gin (last_name  gin_trgm_ops)"
    execute "CREATE INDEX IF NOT EXISTS idx_attendees_email_trgm      ON attendees USING gin (email      gin_trgm_ops)"
    execute "CREATE INDEX IF NOT EXISTS idx_attendees_public_id_trgm  ON attendees USING gin (public_id  gin_trgm_ops)"
  end

  def down
    execute "DROP INDEX IF EXISTS idx_attendees_first_name_trgm"
    execute "DROP INDEX IF EXISTS idx_attendees_last_name_trgm"
    execute "DROP INDEX IF EXISTS idx_attendees_email_trgm"
    execute "DROP INDEX IF EXISTS idx_attendees_public_id_trgm"
  end
end
