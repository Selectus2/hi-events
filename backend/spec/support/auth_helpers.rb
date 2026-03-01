# frozen_string_literal: true

module AuthHelpers
  def get_auth_headers(user, account)
    post "/api/v1/auth/login", params: {
      user: { email: user.email, password: "Password1!" }
    }
    token = response.headers["Authorization"]
    { "Authorization" => token, "Content-Type" => "application/json" }
  end
end

RSpec.configure do |config|
  config.include AuthHelpers, type: :request
end
