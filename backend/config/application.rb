require_relative "boot"

require "rails"
require "active_model/railtie"
require "active_job/railtie"
require "active_record/railtie"
require "active_storage/engine"
require "action_controller/railtie"
require "action_mailer/railtie"
require "action_view/railtie"

Bundler.require(*Rails.groups)

module HiEvents
  class Application < Rails::Application
    config.load_defaults 7.2

    config.autoload_lib(ignore: %w[assets tasks])

    config.api_only = true

    # Active Job queue adapter
    config.active_job.queue_adapter = :sidekiq

    # Eager load paths
    config.eager_load_paths += %W[
      #{root}/app/services
      #{root}/app/contracts
      #{root}/app/serializers
      #{root}/app/exporters
    ]

    # Default mailer URL options (override in environments)
    config.action_mailer.default_url_options = {
      host: ENV.fetch("APP_HOST", "localhost"),
      port: ENV.fetch("APP_PORT", 3000)
    }

    config.i18n.default_locale = :en
    config.time_zone           = "UTC"
  end
end
