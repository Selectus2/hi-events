# frozen_string_literal: true

require "rails_helper"

RSpec.describe Ability, type: :model do
  let(:account) { create(:account) }

  subject(:ability) { Ability.new(user, account_user) }

  context "as ADMIN" do
    let(:user)         { create(:user) }
    let(:account_user) { create(:account_user, user: user, account: account, role: "ADMIN") }

    it { is_expected.to be_able_to(:manage, :all) }
    it { is_expected.to be_able_to(:destroy, Event.new(account: account)) }
    it { is_expected.to be_able_to(:manage, Account.new(id: account.id)) }
  end

  context "as ORGANIZER" do
    let(:user)         { create(:user) }
    let(:account_user) { create(:account_user, user: user, account: account, role: "ORGANIZER") }

    it { is_expected.to be_able_to(:manage, Event.new) }
    it { is_expected.to be_able_to(:manage, Order.new) }
    it { is_expected.to be_able_to(:read, Account.new) }
    it { is_expected.not_to be_able_to(:destroy, Event.new) }
    it { is_expected.not_to be_able_to(:destroy, Account.new) }
  end

  context "as GUEST" do
    let(:user)         { create(:user) }
    let(:account_user) { create(:account_user, user: user, account: account, role: "GUEST") }

    it { is_expected.to be_able_to(:read, Event.new) }
    it { is_expected.not_to be_able_to(:create, Event.new) }
    it { is_expected.not_to be_able_to(:manage, Order.new) }
  end

  context "with nil user" do
    let(:user)         { nil }
    let(:account_user) { nil }

    it { is_expected.not_to be_able_to(:read, Event.new) }
    it { is_expected.not_to be_able_to(:manage, :all) }
  end

  context "own user record" do
    let(:user)         { create(:user) }
    let(:account_user) { create(:account_user, user: user, account: account, role: "GUEST") }

    it { is_expected.to be_able_to(:read, user) }
    it { is_expected.to be_able_to(:update, user) }
    it { is_expected.not_to be_able_to(:update, create(:user)) }
  end
end
