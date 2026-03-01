# frozen_string_literal: true

class Ability
  include CanCan::Ability

  def initialize(user, account_user = nil)
    return unless user && account_user

    case account_user.role
    when "ADMIN"
      can :manage, :all

    when "ORGANIZER"
      can :manage, [Event, Product, ProductCategory, Order, Attendee,
                    Question, PromoCode, CheckInList, CapacityAssignment,
                    Webhook, Message, Image, Organizer]
      can :read,   [Account, TaxAndFee, AccountUser]
      cannot :destroy, Event

    when "GUEST"
      can :read, Event
    end

    # All roles: own user record
    can [:read, :update], User, id: user.id
  end
end
