.PHONY: setup dev test lint migrate seed console logs

# Start all services via Docker Compose
dev:
	docker compose up

# Start services in background
dev-bg:
	docker compose up -d

# Stop all services
stop:
	docker compose down

# Run database migrations (inside the web container)
migrate:
	docker compose run --rm web bundle exec rails db:migrate

# Open a Rails console inside the web container
console:
	docker compose run --rm web bundle exec rails console

# Run the full test suite
test:
	bundle exec rspec

# Run only failing specs
test-failed:
	bundle exec rspec --only-failures

# Run Rubocop with autocorrect
lint:
	bundle exec rubocop -a

# Run Rubocop (no autocorrect, for CI)
lint-ci:
	bundle exec rubocop --no-color --format progress

# Tail Rails logs from the web container
logs:
	docker compose logs -f web

# Tail Sidekiq logs
logs-sidekiq:
	docker compose logs -f sidekiq

# Build Docker image
build:
	docker compose build

# Remove containers, volumes, and images
clean:
	docker compose down -v --rmi local
