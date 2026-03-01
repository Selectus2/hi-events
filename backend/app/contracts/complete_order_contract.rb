# frozen_string_literal: true

module Contracts
  class CompleteOrderContract < Dry::Validation::Contract
    params do
      required(:first_name).filled(:string)
      required(:last_name).filled(:string)
      required(:email).filled(:string)
      optional(:payment_provider).maybe(:string)
      optional(:address).maybe(:hash)
      optional(:attendees).array(:hash) do
        optional(:first_name).maybe(:string)
        optional(:last_name).maybe(:string)
        optional(:email).maybe(:string)
        required(:product_id).filled(:integer)
        required(:product_price_id).filled(:integer)
        optional(:locale).maybe(:string)
        optional(:question_answers).array(:hash) do
          required(:question_id).filled(:integer)
          optional(:answer)
        end
      end
      optional(:question_answers).array(:hash) do
        required(:question_id).filled(:integer)
        optional(:answer)
      end
    end
    rule(:email) { key.failure("is not valid") unless value.match?(URI::MailTo::EMAIL_REGEXP) }
  end
end
