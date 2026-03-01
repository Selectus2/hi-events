class AddTrgmIndexesToOrders < ActiveRecord::Migration[7.2]
  def up
    execute "CREATE INDEX IF NOT EXISTS idx_orders_first_name_trgm ON orders USING gin (first_name gin_trgm_ops)"
    execute "CREATE INDEX IF NOT EXISTS idx_orders_last_name_trgm  ON orders USING gin (last_name  gin_trgm_ops)"
    execute "CREATE INDEX IF NOT EXISTS idx_orders_email_trgm      ON orders USING gin (email      gin_trgm_ops)"
    execute "CREATE INDEX IF NOT EXISTS idx_orders_public_id_trgm  ON orders USING gin (public_id  gin_trgm_ops)"
  end

  def down
    execute "DROP INDEX IF EXISTS idx_orders_first_name_trgm"
    execute "DROP INDEX IF EXISTS idx_orders_last_name_trgm"
    execute "DROP INDEX IF EXISTS idx_orders_email_trgm"
    execute "DROP INDEX IF EXISTS idx_orders_public_id_trgm"
  end
end
