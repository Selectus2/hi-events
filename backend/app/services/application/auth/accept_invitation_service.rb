# frozen_string_literal: true

module Application
  module Auth
    class AcceptInvitationService
      def initialize(token:, password:, password_confirmation:, first_name:, last_name:)
        @token                 = token
        @password              = password
        @password_confirmation = password_confirmation
        @first_name            = first_name
        @last_name             = last_name
      end

      def call
        account_user = AccountUser.find_by!(invitation_token: @token, status: "INVITED")

        user = account_user.user
        user.update!(
          first_name:            @first_name,
          last_name:             @last_name,
          password:              @password,
          password_confirmation: @password_confirmation,
          status:                "ACTIVE"
        )

        account_user.update!(
          status:           "ACTIVE",
          invitation_token: nil,
          invitation_accepted_at: Time.current
        )

        { user: user, account: account_user.account }
      end
    end
  end
end
