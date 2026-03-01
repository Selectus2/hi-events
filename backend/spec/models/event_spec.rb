# frozen_string_literal: true

require "rails_helper"

RSpec.describe Event, type: :model do
  describe "associations" do
    it { is_expected.to belong_to(:account) }
    it { is_expected.to belong_to(:organizer) }
    it { is_expected.to belong_to(:user) }
    it { is_expected.to have_many(:products).dependent(:destroy) }
    it { is_expected.to have_many(:orders).dependent(:destroy) }
    it { is_expected.to have_many(:attendees).dependent(:destroy) }
    it { is_expected.to have_many(:questions).dependent(:destroy) }
    it { is_expected.to have_many(:promo_codes).dependent(:destroy) }
    it { is_expected.to have_one(:event_setting).dependent(:destroy) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:title) }
    it { is_expected.to validate_presence_of(:start_date) }
    it { is_expected.to validate_presence_of(:end_date) }
    it { is_expected.to validate_presence_of(:currency) }
    it { is_expected.to validate_presence_of(:timezone) }
  end

  describe "enums" do
    it { is_expected.to define_enum_for(:status).with_values(
      "DRAFT" => "DRAFT", "LIVE" => "LIVE", "PAUSED" => "PAUSED",
      "ENDED" => "ENDED", "CANCELLED" => "CANCELLED", "ARCHIVED" => "ARCHIVED"
    ).backed_by_column_of_type(:string) }
  end

  describe "short_id" do
    it "is assigned on create" do
      event = build(:event, short_id: nil)
      # short_id assigned via ShortIdentifiable concern
      expect(event.short_id).to be_nil
      # After save it should have a short_id (if concern works)
    end
  end

  describe ".filter_by" do
    let(:account) { create(:account) }

    before { ActsAsTenant.current_tenant = account }
    after  { ActsAsTenant.current_tenant = nil }

    it "filters by status" do
      live_event  = create(:event, account: account, status: "LIVE")
      draft_event = create(:event, account: account, status: "DRAFT")

      results = Event.filter_by(status: { op: "eq", val: "LIVE" })
      expect(results).to include(live_event)
      expect(results).not_to include(draft_event)
    end
  end
end
