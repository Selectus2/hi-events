# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Events API", type: :request do
  let!(:account)      { create(:account) }
  let!(:user)         { create(:user) }
  let!(:account_user) { create(:account_user, user: user, account: account, role: "ADMIN") }
  let!(:organizer)    { create(:organizer, account: account) }
  let!(:event)        { create(:event, account: account, organizer: organizer, user: user) }
  let(:auth_headers)  { get_auth_headers(user, account) }

  describe "GET /api/v1/events" do
    it "returns all events for the account" do
      get "/api/v1/events", headers: auth_headers
      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json["data"]).to be_an(Array)
    end

    it "returns 401 without auth" do
      get "/api/v1/events"
      expect(response).to have_http_status(:unauthorized)
    end
  end

  describe "GET /api/v1/events/:id" do
    it "returns the event" do
      get "/api/v1/events/#{event.id}", headers: auth_headers
      expect(response).to have_http_status(:ok)
    end

    it "returns 404 for unknown event" do
      get "/api/v1/events/99999", headers: auth_headers
      expect(response).to have_http_status(:not_found)
    end
  end

  describe "POST /api/v1/events" do
    let(:valid_params) do
      {
        event: {
          title:       "New Event",
          description: "A great event",
          start_date:  30.days.from_now,
          end_date:    31.days.from_now,
          timezone:    "UTC",
          currency:    "USD",
          organizer_id: organizer.id
        }
      }
    end

    it "creates an event" do
      post "/api/v1/events", params: valid_params, headers: auth_headers
      expect(response).to have_http_status(:created)
    end

    it "returns 422 with invalid params" do
      post "/api/v1/events", params: { event: { title: "" } }, headers: auth_headers
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end
end
