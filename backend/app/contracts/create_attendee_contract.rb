# frozen_string_literal: true

module Contracts
  class CreateAttendeeContract < Dry::Validation::Contract
    params do
      required(:first_name).filled(:string)
      required(:last_name).filled(:string)
      required(:email).filled(:string)
      required(:product_id).filled(:integer)
      required(:product_price_id).filled(:integer)
    end
    rule(:email) { key.failure("is not valid") unless value.match?(URI::MailTo::EMAIL_REGEXP) }
  end
end
