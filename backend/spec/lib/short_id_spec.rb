# frozen_string_literal: true

require "rails_helper"

RSpec.describe ShortId do
  describe ".generate" do
    it "generates a string of the specified length" do
      expect(ShortId.generate(size: 12)).to have_attributes(length: 12)
    end

    it "uses only characters from the alphabet" do
      result = ShortId.generate(size: 50)
      expect(result).to match(/\A[0-9a-zA-Z]+\z/)
    end

    it "generates unique IDs" do
      ids = Array.new(100) { ShortId.generate }
      expect(ids.uniq.size).to eq(100)
    end
  end

  describe ".order_short_id" do
    it "starts with O-" do
      expect(ShortId.order_short_id).to start_with("O-")
    end

    it "is uppercase after prefix" do
      id = ShortId.order_short_id
      suffix = id.sub("O-", "")
      expect(suffix).to eq(suffix.upcase)
    end
  end

  describe ".public_id" do
    it "returns a UUID-formatted string" do
      expect(ShortId.public_id).to match(/\A[0-9a-f-]{36}\z/)
    end
  end
end
