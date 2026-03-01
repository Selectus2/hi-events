# frozen_string_literal: true

module Application
  module Auth
    class RegisterUserService
      def self.call(params) = new(params).call

      def initialize(params)
        @params = params.to_h.with_indifferent_access
      end

      def call
        ActiveRecord::Base.transaction do
          account_params = @params[:account] || {}
          account = Account.create!(
            name:          account_params[:name] || "#{@params[:first_name]}'s Account",
            email:         @params[:email],
            currency_code: account_params[:currency_code] || "USD",
            timezone:      account_params[:timezone] || @params[:timezone] || "UTC"
          )

          user = User.create!(
            first_name:            @params[:first_name],
            last_name:             @params[:last_name],
            email:                 @params[:email],
            password:              @params[:password],
            password_confirmation: @params[:password_confirmation],
            status:                "ACTIVE",
            timezone:              @params[:timezone] || "UTC",
            locale:                @params[:locale] || "en"
          )

          AccountUser.create!(
            account:          account,
            user:             user,
            role:             "ADMIN",
            status:           "ACTIVE",
            is_account_owner: true
          )

          AccountConfiguration.create!(account: account)

          { success: true, user: user, account: account }
        end
      rescue ActiveRecord::RecordInvalid => e
        { success: false, errors: e.record.errors.full_messages }
      end
    end
  end
end
