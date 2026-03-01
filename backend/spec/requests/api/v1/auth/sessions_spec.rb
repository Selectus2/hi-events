# frozen_string_literal: true

require "rails_helper"

RSpec.describe "POST /api/v1/auth/login", type: :request do
  let!(:account) { create(:account) }
  let!(:user)    { create(:user, email: "test@example.com", password: "Password1!") }
  let!(:account_user) { create(:account_user, user: user, account: account, role: "ADMIN") }

  context "with valid credentials" do
    it "returns a JWT token" do
      post "/api/v1/auth/login", params: {
        user: { email: "test@example.com", password: "Password1!" }
      }
      expect(response).to have_http_status(:ok)
      expect(response.headers["Authorization"]).to match(/^Bearer /)
    end
  end

  context "with invalid credentials" do
    it "returns 401" do
      post "/api/v1/auth/login", params: {
        user: { email: "test@example.com", password: "wrongpassword" }
      }
      expect(response).to have_http_status(:unauthorized)
    end
  end
end
