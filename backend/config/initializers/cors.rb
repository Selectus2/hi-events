Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    origins ENV.fetch("FRONTEND_URL", "http://localhost:5678").split(",").map(&:strip)

    resource "*",
             headers:     :any,
             methods:     %i[get post put patch delete options head],
             credentials: true,
             expose:      ["Authorization"]
  end
end
