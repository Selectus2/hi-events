#!/bin/sh

cd /rails

if ! bundle exec rails db:migrate --trace; then
    echo "============================================"
    echo "ERROR: Migrations could not complete. Check the error above."
    echo "Ensure DATABASE_URL or DB_* environment variables are set."
    echo "============================================"
fi

bundle exec rails runner "Rails.cache.clear" 2>/dev/null || true

chown -R rails:rails /rails/storage /rails/tmp /rails/log
chmod -R 775 /rails/storage /rails/tmp

exec /usr/bin/supervisord -c /etc/supervisord.conf
