# frozen_string_literal: true

require "rails_helper"

RSpec.describe Order, type: :model do
  describe "associations" do
    it { is_expected.to belong_to(:event) }
    it { is_expected.to have_many(:order_items).dependent(:destroy) }
    it { is_expected.to have_many(:attendees).dependent(:destroy) }
    it { is_expected.to have_many(:order_refunds).dependent(:destroy) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:email) }
    it { is_expected.to validate_presence_of(:status) }
    it { is_expected.to validate_presence_of(:currency) }
  end

  describe "scopes" do
    let(:account)  { create(:account) }
    let(:event)    { create(:event, account: account) }

    before { ActsAsTenant.current_tenant = account }
    after  { ActsAsTenant.current_tenant = nil }

    it ".completed returns only completed orders" do
      completed = create(:order, event: event, status: "COMPLETED")
      reserved  = create(:order, event: event, status: "RESERVED")

      expect(Order.completed).to include(completed)
      expect(Order.completed).not_to include(reserved)
    end

    it ".reserved returns only reserved orders" do
      reserved = create(:order, :reserved, event: event)
      completed = create(:order, event: event)

      expect(Order.reserved).to include(reserved)
      expect(Order.reserved).not_to include(completed)
    end
  end
end
