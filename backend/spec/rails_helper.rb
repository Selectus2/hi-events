# frozen_string_literal: true

require "spec_helper"
ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
abort("The Rails environment is running in production mode!") if Rails.env.production?
require "rspec/rails"

# Load support files
Dir[Rails.root.join("spec/support/**/*.rb")].sort.each { |f| require f }

begin
  ActiveRecord::Migration.maintain_test_schema!
rescue ActiveRecord::PendingMigrationError => e
  abort e.to_s.strip
end

RSpec.configure do |config|
  config.fixture_paths    = [Rails.root.join("spec/fixtures")]

  # Use DatabaseCleaner rather than transactional fixtures so request specs
  # (which run in a separate thread) see the test data correctly.
  config.use_transactional_fixtures = false

  config.infer_spec_type_from_file_location!
  config.filter_rails_from_backtrace!

  # Allow running focused examples with `fit`, `fdescribe`, `fcontext`
  config.filter_run_when_matching :focus

  # Persist example status for --only-failures / --next-failure
  config.example_status_persistence_file_path = "spec/examples.txt"

  # FactoryBot
  config.include FactoryBot::Syntax::Methods

  # Devise helpers for request specs
  config.include Devise::Test::IntegrationHelpers, type: :request

  # Bullet N+1 detection in test suite
  if defined?(Bullet)
    config.before(:each) { Bullet.start_request }
    config.after(:each) do
      Bullet.perform_out_of_channel_notifications if Bullet.notification?
      Bullet.end_request
    end
  end
end

Shoulda::Matchers.configure do |config|
  config.integrate do |with|
    with.test_framework :rspec
    with.library :rails
  end
end
