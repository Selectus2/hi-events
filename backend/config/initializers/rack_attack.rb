class Rack::Attack
  # Throttle login attempts
  throttle("login/ip", limit: 20, period: 1.minute) do |req|
    req.ip if req.path == "/api/v1/auth/login" && req.post?
  end

  throttle("login/email", limit: 10, period: 5.minutes) do |req|
    if req.path == "/api/v1/auth/login" && req.post?
      body = JSON.parse(req.body.read) rescue {}
      req.body.rewind
      body["email"].to_s.downcase.gsub(/\s+/, "") if body["email"].present?
    end
  end

  # Throttle password reset
  throttle("password-reset/ip", limit: 10, period: 10.minutes) do |req|
    req.ip if req.path.start_with?("/api/v1/auth/forgot-password") && req.post?
  end

  # Throttle public order creation (event_id is a short_id string, not numeric)
  throttle("order-create/ip", limit: 30, period: 1.minute) do |req|
    req.ip if req.path.match?(%r{/public/v1/events/[^/]+/order$}) && req.post?
  end

  # Throttle general API calls
  throttle("api/ip", limit: 300, period: 5.minutes) do |req|
    req.ip if req.path.start_with?("/api/") || req.path.start_with?("/public/")
  end

  self.throttled_responder = lambda do |env|
    [
      429,
      { "Content-Type" => "application/json" },
      [{ error: "Rate limit exceeded. Please try again later." }.to_json]
    ]
  end
end
